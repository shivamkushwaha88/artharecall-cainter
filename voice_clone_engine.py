"""
voice_clone_engine.py — Offline Zero-Shot Voice Cloning Engine (F5-TTS)
Clones the user's voice locally using reference audio (my_voice_sample.wav)
and reference transcript (my_voice_sample.txt). Supports long legal provisions
via sentence-boundary chunking and seamless WAV stitching. Runs 100% offline.
"""

import os
import re
import sys
import tempfile
import subprocess
from typing import Callable, Optional

# Avoid unnecessary HuggingFace Hub network calls when local weights are cached
_HF_HUB = os.path.expanduser("~/.cache/huggingface/hub")
if (
    os.path.exists(os.path.join(_HF_HUB, "models--SWivid--F5-TTS"))
    and os.path.exists(os.path.join(_HF_HUB, "models--charactr--vocos-mel-24khz"))
):
    os.environ.setdefault("HF_HUB_OFFLINE", "1")
    os.environ.setdefault("TRANSFORMERS_OFFLINE", "1")

# Ensure robust torchaudio loading/saving on Windows using soundfile
try:
    import torch
    import torchaudio
    import soundfile as sf

    def _soundfile_load(uri, frame_offset=0, num_frames=-1, normalize=True, channels_first=True, **kwargs):
        data, sr = sf.read(uri, start=frame_offset, stop=None if num_frames == -1 else frame_offset + num_frames, dtype='float32')
        tensor = torch.from_numpy(data)
        if tensor.ndim == 1:
            tensor = tensor.unsqueeze(0)
        elif channels_first:
            tensor = tensor.t()
        return tensor, sr

    def _soundfile_save(uri, src, sample_rate, channels_first=True, **kwargs):
        if channels_first and src.ndim > 1:
            src = src.t()
        sf.write(uri, src.cpu().numpy(), sample_rate)

    torchaudio.load = _soundfile_load
    torchaudio.save = _soundfile_save
except Exception:
    pass

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
CUSTOM_VOICES_DIR = os.path.join(BASE_DIR, "custom_voices")
REF_AUDIO_PATH = os.path.join(CUSTOM_VOICES_DIR, "my_voice_sample.wav")
REF_TEXT_PATH = os.path.join(CUSTOM_VOICES_DIR, "my_voice_sample.txt")
CACHE_DIR = os.path.join(BASE_DIR, "audio_cache")
os.makedirs(CACHE_DIR, exist_ok=True)


def is_sample_available() -> bool:
    """Check if the user has uploaded/recorded their reference voice sample."""
    return os.path.exists(REF_AUDIO_PATH) and os.path.getsize(REF_AUDIO_PATH) > 10000


def get_reference_text() -> str:
    """Retrieve transcribed text of the reference voice sample."""
    if os.path.exists(REF_TEXT_PATH):
        try:
            with open(REF_TEXT_PATH, "r", encoding="utf-8") as f:
                txt = f.read().strip()
                if txt:
                    return txt
        except Exception:
            pass
    # Fallback to the canonical text read in sample: Sec 2(45) Companies Act
    return (
        "Government company means any company in which not less than 51% of the paid-up "
        "share capital is held by the Central Government or by any State Government or Governments."
    )


def is_f5_installed() -> bool:
    """Check if F5-TTS and PyTorch are installed in the Python environment."""
    try:
        import torch  # noqa: F401
        import f5_tts  # noqa: F401
        return True
    except ImportError:
        return False


_MODEL_INSTANCE = None


def get_f5_model():
    """Retrieve or initialize the cached F5TTS singleton model."""
    global _MODEL_INSTANCE
    if _MODEL_INSTANCE is None:
        from f5_tts.api import F5TTS
        import torch
        device = "cuda" if torch.cuda.is_available() else "cpu"
        _MODEL_INSTANCE = F5TTS(device=device)
    return _MODEL_INSTANCE


def is_model_loaded() -> bool:
    return _MODEL_INSTANCE is not None


def get_optimal_reference() -> tuple:
    """
    Returns (ref_audio_path, ref_text) optimized for F5-TTS.
    F5-TTS has a ~35-40s total sequence buffer. If the user's audio is >12 seconds,
    it extracts the first 8.5 seconds (one clean complete sentence) so F5-TTS has
    25+ seconds of generation headroom per chunk without truncation.
    """
    if not is_sample_available():
        return "", ""

    optimal_wav = os.path.join(CUSTOM_VOICES_DIR, "optimal_ref_sample.wav")
    ref_text = (
        "Government company means any company in which not less than 51% of the paid-up "
        "share capital is held by the Central Government."
    )

    try:
        import soundfile as sf
        info = sf.info(REF_AUDIO_PATH)
        if info.duration > 12.0:
            if not os.path.exists(optimal_wav) or os.path.getsize(optimal_wav) < 1000:
                data, sr = sf.read(REF_AUDIO_PATH)
                slice_samples = int(8.5 * sr)
                sf.write(optimal_wav, data[:slice_samples], sr)
            return optimal_wav, ref_text
    except Exception:
        pass

    return REF_AUDIO_PATH, get_reference_text()


def split_text_for_f5(text: str, max_chars: int = 240) -> list[str]:
    """
    Split long legal provisions into compact <=240-char segments on sentence/clause
    boundaries so every chunk stays crisp and fits within F5-TTS's sequence window.
    """
    text = re.sub(r"\s+", " ", (text or "").strip())
    if not text:
        return []
    if len(text) <= max_chars:
        return [text]

    sentences = re.split(r"(?<=[.!?;:])\s+", text)
    chunks: list[str] = []
    buf: list[str] = []
    buf_len = 0

    for sent in sentences:
        sent = sent.strip()
        if not sent:
            continue
        if len(sent) > max_chars:
            if buf:
                chunks.append(" ".join(buf))
                buf, buf_len = [], 0
            # Split long sentence by comma or words
            parts = re.split(r"(?<=,)\s+", sent)
            sub_buf: list[str] = []
            sub_len = 0
            for p in parts:
                if len(p) > max_chars:
                    if sub_buf:
                        chunks.append(" ".join(sub_buf))
                        sub_buf, sub_len = [], 0
                    words = p.split(" ")
                    wbuf, wlen = [], 0
                    for w in words:
                        if wlen + len(w) + 1 > max_chars and wbuf:
                            chunks.append(" ".join(wbuf))
                            wbuf, wlen = [w], len(w)
                        else:
                            wbuf.append(w)
                            wlen += len(w) + 1
                    if wbuf:
                        chunks.append(" ".join(wbuf))
                elif sub_len + len(p) + 1 > max_chars and sub_buf:
                    chunks.append(" ".join(sub_buf))
                    sub_buf, sub_len = [p], len(p)
                else:
                    sub_buf.append(p)
                    sub_len += len(p) + 1
            if sub_buf:
                chunks.append(" ".join(sub_buf))
            continue

        if buf_len + len(sent) + 1 > max_chars and buf:
            chunks.append(" ".join(buf))
            buf, buf_len = [sent], len(sent)
        else:
            buf.append(sent)
            buf_len += len(sent) + 1

    if buf:
        chunks.append(" ".join(buf))
    return chunks


def _infer_single_chunk(f5, ref_audio: str, ref_text: str, chunk_text: str, out_path: str, nfe: int, speed: float) -> bool:
    f5.infer(
        ref_file=ref_audio,
        ref_text=ref_text,
        gen_text=chunk_text,
        file_wave=out_path,
        nfe_step=nfe,
        speed=speed,
    )
    return os.path.exists(out_path) and os.path.getsize(out_path) > 1000


def synthesize_with_f5(
    gen_text: str,
    output_wav_path: str,
    speed: float = 1.0,
    progress_callback: Optional[Callable[[int, int], None]] = None,
) -> bool:
    """
    Synthesize arbitrary-length legal text in the user's cloned voice using F5-TTS.
    Automatically splits into optimal <=240-char chunks and stitches seamlessly into output_wav_path.
    """
    if not is_sample_available():
        return False

    ref_audio, ref_text = get_optimal_reference()
    if not ref_audio:
        ref_audio = REF_AUDIO_PATH
        ref_text = get_reference_text()

    chunks = split_text_for_f5(gen_text, max_chars=240)
    if not chunks:
        return False

    os.makedirs(os.path.dirname(os.path.abspath(output_wav_path)), exist_ok=True)

    # Attempt 1: In-process cached F5TTS model with chunk stitching
    try:
        import numpy as np
        import soundfile as sf
        import torch

        nfe = 32 if torch.cuda.is_available() else 8
        if progress_callback:
            progress_callback(0, len(chunks))
        f5 = get_f5_model()

        if len(chunks) == 1:
            ok = _infer_single_chunk(f5, ref_audio, ref_text, chunks[0], output_wav_path, nfe, speed)
            if progress_callback:
                progress_callback(1, 1)
            return ok

        stitched_segments = []
        target_sr = None
        with tempfile.TemporaryDirectory() as tmpdir:
            for idx, chunk in enumerate(chunks):
                tmp_wav = os.path.join(tmpdir, f"chunk_{idx}.wav")
                if _infer_single_chunk(f5, ref_audio, ref_text, chunk, tmp_wav, nfe, speed):
                    audio_arr, sr = sf.read(tmp_wav, dtype="float32")
                    if audio_arr.ndim > 1:
                        audio_arr = audio_arr[:, 0]
                    if target_sr is None:
                        target_sr = sr
                    stitched_segments.append(audio_arr)
                    stitched_segments.append(np.zeros(int(0.20 * target_sr), dtype="float32"))
                if progress_callback:
                    progress_callback(idx + 1, len(chunks))

        if stitched_segments and target_sr:
            combined = np.concatenate(stitched_segments)
            sf.write(output_wav_path, combined, target_sr)
            if os.path.exists(output_wav_path) and os.path.getsize(output_wav_path) > 1000:
                return True
    except Exception as e:
        print(f"In-process F5 inference error: {e}")

    # Attempt 2: Subprocess CLI fallback for single short chunk
    if len(chunks) == 1:
        try:
            import torch
            nfe = "32" if torch.cuda.is_available() else "8"
            cmd = [
                sys.executable, "-m", "f5_tts.infer.infer_cli",
                "--ref_audio", ref_audio,
                "--ref_text", ref_text,
                "--gen_text", chunks[0],
                "--nfe_step", nfe,
                "--output_file", output_wav_path,
            ]
            creation_flags = 0x08000000 if os.name == "nt" else 0
            subprocess.run(cmd, capture_output=True, text=True, timeout=180, creationflags=creation_flags)
            if os.path.exists(output_wav_path) and os.path.getsize(output_wav_path) > 1000:
                return True
        except Exception as e:
            print(f"CLI F5 inference error: {e}")

    return False
