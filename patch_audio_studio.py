import re

with open("app.py", "r", encoding="utf-8") as f:
    content = f.read()

# 1. Replace render_audio_controller (lines 532 to 872)
old_start_target = "# Dedicated Chrome-Resilient Audio Controller Component\ndef render_audio_controller(title, raw_text):"
old_end_target = 'st.components.v1.html(html_code, height=135)'

idx_start = content.find(old_start_target)
idx_end = content.find(old_end_target)

assert idx_start != -1, "Could not find start target"
assert idx_end != -1, "Could not find end target"

end_of_func = idx_end + len(old_end_target)

new_audio_controller = """# Dedicated Studio Neural Audio Controller Component
def render_audio_controller(title, raw_text):
    import audio_generator
    cleaned = advanced_legal_speech_cleaner(raw_text)
    if not cleaned.strip():
        return

    current_voice = st.session_state.get("selected_voice_model", audio_generator.VOICE_PRIMARY)
    current_rate = st.session_state.get("selected_voice_rate", "-2%")
    
    if "Neerja" in current_voice:
        voice_badge = "👩‍💼 Neerja (Studio Female)"
    elif "Prabhat" in current_voice:
        voice_badge = "👨‍💼 Prabhat (Studio Male)"
    else:
        voice_badge = "🧬 Custom Voice Clone"

    content_hash = abs(hash(f"{cleaned}_{current_voice}_{current_rate}")) % 100000000
    safe_title = re.sub(r'[^a-zA-Z0-9_\\-]', '_', title)[:30]
    filename_base = f"play_{safe_title}_{content_hash}"

    with st.container():
        st.markdown(f\"\"\"
        <div style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); border: 1px solid #38bdf8; border-radius: 10px; padding: 10px 14px; margin-bottom: 8px; box-shadow: 0 4px 14px rgba(14, 165, 233, 0.2);">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px;">
                <span style="font-weight: 700; color: #38bdf8; font-size: 0.9rem;">🎧 {title}</span>
                <span style="font-size: 0.75rem; color: #10b981; background: rgba(16, 185, 129, 0.15); padding: 2px 8px; border-radius: 12px; border: 1px solid rgba(16, 185, 129, 0.3);">
                    🎙️ {voice_badge} · Studio Neural Audio
                </span>
            </div>
            <div style="font-size: 0.8rem; color: #94a3b8; font-style: italic; max-height: 48px; overflow-y: auto; line-height: 1.4; margin-bottom: 6px; padding: 4px 8px; background: rgba(0,0,0,0.25); border-radius: 4px; border-left: 2px solid #38bdf8;">
                {cleaned[:260]}...
            </div>
        </div>
        \"\"\", unsafe_allow_html=True)

        mp3_file = audio_generator.generate_audio_file(cleaned, filename_base, voice=current_voice, rate=current_rate)
        if mp3_file and os.path.exists(mp3_file):
            with open(mp3_file, "rb") as f_aud:
                mp3_bytes = f_aud.read()
            col_a1, col_a2 = st.columns([7.5, 2.5])
            with col_a1:
                st.audio(mp3_bytes, format="audio/mp3", autoplay=True)
            with col_a2:
                st.download_button(
                    label="💾 Download MP3",
                    data=mp3_bytes,
                    file_name=f"{safe_title}.mp3",
                    mime="audio/mp3",
                    key=f"dl_live_audio_{content_hash}",
                    use_container_width=True
                )
        else:
            st.warning("Could not synthesize neural audio.")"""

content = content[:idx_start] + new_audio_controller + content[end_of_func:]

# 2. Add Sidebar Narrator Controls right before "# TOP-LEVEL TABS NAVIGATION"
sidebar_target = "# TOP-LEVEL TABS NAVIGATION"
sidebar_idx = content.find(sidebar_target)
assert sidebar_idx != -1, "Could not find sidebar target"

sidebar_voice_block = """# -------------------------------------------------------------
# SIDEBAR: NARRATOR VOICE & VOICE CLONING STUDIO
# -------------------------------------------------------------
st.sidebar.markdown(\"\"\"
<div style="font-size: 0.78rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; color: #94a3b8; margin: 12px 0 6px 0;">
    🎙️ Narrator & Speech Engine
</div>
\"\"\", unsafe_allow_html=True)

voice_options = {
    "👩‍💼 Neerja (Studio Female — Fluent Indian English)": "en-IN-NeerjaNeural",
    "👨‍💼 Prabhat (Studio Male — Fluent Indian English)": "en-IN-PrabhatNeural",
    "🧬 Custom Voice Clone (My Voice / Beta)": "custom_clone"
}

default_voice_label = st.session_state.get("selected_voice_label", "👩‍💼 Neerja (Studio Female — Fluent Indian English)")
if default_voice_label not in voice_options:
    default_voice_label = "👩‍💼 Neerja (Studio Female — Fluent Indian English)"

selected_voice_label = st.sidebar.radio(
    "Active Narrator Voice:",
    list(voice_options.keys()),
    index=list(voice_options.keys()).index(default_voice_label),
    key="narrator_voice_radio",
    help="Powers all in-browser audio players and offline chapter MP3 downloads across the app."
)
st.session_state["selected_voice_label"] = selected_voice_label
st.session_state["selected_voice_model"] = voice_options[selected_voice_label]

col_spd1, col_spd2 = st.sidebar.columns([1.5, 1.5])
with col_spd1:
    speed_choice = st.selectbox("Reading Pace", ["Normal (1.0x)", "Deliberate (0.9x)", "Fast (1.15x)", "Rapid (1.25x)"], index=0, key="voice_pace_select")
    rate_map = {"Normal (1.0x)": "-2%", "Deliberate (0.9x)": "-10%", "Fast (1.15x)": "+15%", "Rapid (1.25x)": "+25%"}
    st.session_state["selected_voice_rate"] = rate_map.get(speed_choice, "-2%")
with col_spd2:
    st.write("")
    st.write("")
    if st.button("▶️ Test Voice", key="btn_test_sidebar_voice", use_container_width=True):
        st.session_state["active_audio"] = {
            "title": "Voice Calibration Sample",
            "text": "Hello Shiva. Project 88 voice narrator is calibrated and ready. All Corporate and Other Laws statutory provisions and legal analyses are loaded."
        }
        st.rerun()

# If Custom Voice Clone is chosen, show the intake & sample manager
if selected_voice_label == "🧬 Custom Voice Clone (My Voice / Beta)":
    import audio_generator
    sample_file = audio_generator.get_user_voice_sample_path()
    with st.sidebar.expander("🧬 Voice Cloning Studio (30s Sample)", expanded=True):
        st.caption("Clone your own voice so Project 88 speaks law sections in your exact voice.")
        if sample_file:
            st.success(f"✅ Voice Sample Loaded: `{os.path.basename(sample_file)}`")
            with open(sample_file, "rb") as sf:
                st.audio(sf.read())
        else:
            st.info("ℹ️ No voice sample found. Upload a 30-45s audio of you reading a law section below.")
        
        uploaded_voice = st.file_uploader("Upload Voice Sample (.wav or .mp3)", type=["wav", "mp3", "m4a"], key="user_voice_sample_upload")
        if uploaded_voice:
            save_path = os.path.join(audio_generator.CUSTOM_VOICES_DIR, "my_voice_sample.wav")
            with open(save_path, "wb") as f_vs:
                f_vs.write(uploaded_voice.read())
            st.success("✅ Voice sample saved permanently! Cloned voice model activated.")
            st.rerun()

"""

content = content[:sidebar_idx] + sidebar_voice_block + content[sidebar_idx:]

# 3. Update chapter MP3 download call to pass voice and rate
old_dl_call = "mp3_file = audio_generator.generate_audio_file(cleaned_script, f\"chapter_{ch_id}_{clean_ch_name}\")"
new_dl_call = "active_v = st.session_state.get('selected_voice_model', audio_generator.VOICE_PRIMARY)\n                        active_r = st.session_state.get('selected_voice_rate', '-2%')\n                        mp3_file = audio_generator.generate_audio_file(cleaned_script, f\"chapter_{ch_id}_{clean_ch_name}\", voice=active_v, rate=active_r)"

assert old_dl_call in content, "Could not find old_dl_call"
content = content.replace(old_dl_call, new_dl_call, 1)

with open("app.py", "w", encoding="utf-8") as f:
    f.write(content)

print("Patch applied successfully to app.py!")
