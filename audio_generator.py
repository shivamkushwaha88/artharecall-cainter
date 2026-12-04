"""
audio_generator.py — Studio-grade Indian English Speech Synthesis & Offline Audio Downloader
Uses edge-tts (Microsoft Neural Voices: en-IN-NeerjaExpressiveNeural / en-IN-NeerjaNeural
& en-IN-PrabhatNeural) with automatic retry/fallback and offline Windows SAPI fallback.
"""

import os
import re
import asyncio
import concurrent.futures
import subprocess

CACHE_DIR = os.path.join(os.path.dirname(__file__), "audio_cache")
os.makedirs(CACHE_DIR, exist_ok=True)

VOICE_PRIMARY = "en-IN-NeerjaExpressiveNeural"   # Expressive, natural Indian English female
VOICE_PRIMARY_FALLBACK = "en-IN-NeerjaNeural"    # Standard Indian English female fallback
VOICE_MALE = "en-IN-PrabhatNeural"               # Natural, fluent Indian English male


def split_text_into_chunks(text: str, max_chars: int = 1800) -> list:
    """Split text along sentence boundaries into digestible chunks for resilient TTS streaming."""
    sentences = re.split(r'(?<=[.!?])\s+', text)
    chunks = []
    curr = []
    curr_len = 0
    for s in sentences:
        s = s.strip()
        if not s:
            continue
        if curr_len + len(s) + 1 > max_chars:
            if curr:
                chunks.append(" ".join(curr))
                curr = [s]
                curr_len = len(s)
            else:
                chunks.append(s)
                curr = []
                curr_len = 0
        else:
            curr.append(s)
            curr_len += len(s) + 1
    if curr:
        chunks.append(" ".join(curr))
    return chunks


def _run_coro(coro):
    """Run an async coroutine safely even if an event loop is already active."""
    try:
        asyncio.get_running_loop()
    except RuntimeError:
        return asyncio.run(coro)
    with concurrent.futures.ThreadPoolExecutor(max_workers=1) as pool:
        return pool.submit(asyncio.run, coro).result()


def resolve_voice_and_tag(voice: str = VOICE_PRIMARY) -> tuple[str, str]:
    """Resolve any requested voice into Neerja Expressive (female) or Prabhat (male)."""
    if voice and "Prabhat" in voice:
        return VOICE_MALE, "male"
    if voice == VOICE_PRIMARY_FALLBACK:
        return VOICE_PRIMARY_FALLBACK, "female"
    return VOICE_PRIMARY, "female"


async def _synthesize_chunk(edge_tts_mod, chunk: str, voice_name: str, rate: str) -> bytes:
    """Synthesize a single chunk with short retries and fallback voice for female."""
    candidate_voices = [voice_name]
    if voice_name == VOICE_PRIMARY and VOICE_PRIMARY_FALLBACK not in candidate_voices:
        candidate_voices.append(VOICE_PRIMARY_FALLBACK)

    last_err = None
    for v in candidate_voices:
        for attempt in range(2):
            try:
                communicate = edge_tts_mod.Communicate(chunk, voice=v, rate=rate)
                buf = bytearray()
                async for packet in communicate.stream():
                    if packet["type"] == "audio":
                        buf.extend(packet["data"])
                if len(buf) > 0:
                    return bytes(buf)
            except Exception as exc:
                last_err = exc
                await asyncio.sleep(0.35 * (attempt + 1))
    if last_err:
        raise last_err
    return b""


def generate_audio_file(
    text: str,
    filename_base: str,
    voice: str = VOICE_PRIMARY,
    rate: str = "-2%",
    **_ignored,
) -> str:
    """Generate and cache an MP3 (or fallback WAV) file from text. Returns absolute file path."""
    clean_base = re.sub(r'[^a-zA-Z0-9_\-]', '_', filename_base)
    resolved_voice, voice_tag = resolve_voice_and_tag(voice)

    mp3_path = os.path.join(CACHE_DIR, f"{clean_base}_{voice_tag}.mp3")
    wav_path = os.path.join(CACHE_DIR, f"{clean_base}_{voice_tag}.wav")

    # Return immediately if already cached
    if os.path.exists(mp3_path) and os.path.getsize(mp3_path) > 1000:
        return mp3_path
    if os.path.exists(wav_path) and os.path.getsize(wav_path) > 1000:
        return wav_path

    # Studio-grade neural MP3 via edge-tts
    try:
        import edge_tts

        chunks = split_text_into_chunks(text, max_chars=1800)

        async def _speak():
            temp_mp3 = mp3_path + ".tmp"
            try:
                with open(temp_mp3, "wb") as f_out:
                    for chunk in chunks:
                        audio_bytes = await _synthesize_chunk(edge_tts, chunk, resolved_voice, rate)
                        if audio_bytes:
                            f_out.write(audio_bytes)
                if os.path.exists(temp_mp3) and os.path.getsize(temp_mp3) > 1000:
                    if os.path.exists(mp3_path):
                        os.remove(mp3_path)
                    os.rename(temp_mp3, mp3_path)
            finally:
                if os.path.exists(temp_mp3):
                    try:
                        os.remove(temp_mp3)
                    except OSError:
                        pass

        _run_coro(_speak())
        if os.path.exists(mp3_path) and os.path.getsize(mp3_path) > 1000:
            return mp3_path
    except Exception:
        pass

    # Offline Fallback on Windows: System.Speech synthesizer to WAV (Silent: No window popups)
    if os.name == "nt":
        try:
            escaped_text = text[:1500].replace("'", "''").replace('"', '`"')
            ps_cmd = (
                f"Add-Type -AssemblyName System.Speech; "
                f"$s = New-Object System.Speech.Synthesis.SpeechSynthesizer; "
                f"$s.Rate = 0; "
                f"$s.SetOutputToWaveFile('{wav_path}'); "
                f"$s.Speak('{escaped_text}'); "
                f"$s.Dispose()"
            )
            subprocess.run(
                ["powershell", "-NoProfile", "-Command", ps_cmd],
                check=True,
                timeout=20,
                creationflags=0x08000000,
            )
            if os.path.exists(wav_path) and os.path.getsize(wav_path) > 1000:
                return wav_path
        except Exception:
            pass

    return ""
