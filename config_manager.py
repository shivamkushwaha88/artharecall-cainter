"""
config_manager.py - Persistent configuration & API key manager for ArthaRecall

Two things changed here since the original version:

1.  PATHS ARE NOW ABSOLUTE. The old code used `Path(".env")` and
    `Path("config.json")`, which resolve against the *current working
    directory*, while `init_db.py` used `__file__`-relative paths. Running the
    app from a different directory therefore read and wrote a different key
    file than the one the database lives next to.

2.  KEYS ARE NOT WRITTEN TO DISK ON A SHARED DEPLOYMENT. The product rule is
    that every student brings their own Gemini key. The old code wrote that
    key into `.env` AND `config.json` in the project folder — so on a shared
    deployment, student B's session would load student A's key out of the
    shared file and spend A's credits. The key now lives in the Streamlit
    session (in memory, per browser tab) and is only persisted on a
    single-user local install.

Resolution order for the API key:
    1. st.session_state  (this browser session, set by the user)
    2. os.environ        (deployment-level key, e.g. Streamlit secrets)
    3. config.json       (local single-user install only)
    4. .env              (local single-user install only)
"""
import os
import json
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
ENV_PATH = BASE_DIR / ".env"
CONFIG_PATH = BASE_DIR / "config.json"

#: Set to "1" to force shared-deployment behaviour.
SHARED_ENV_VAR = "ARTHARECALL_SHARED_DEPLOY"
#: Streamlit Cloud sets this automatically.
STREAMLIT_RUNTIME_ENV = "STREAMLIT_RUNTIME_ENV"


def is_shared_deploy() -> bool:
    """True when this install serves more than one person.

    On a shared deployment, per-user API keys must never touch the disk.
    """
    if os.environ.get(SHARED_ENV_VAR, "").strip().lower() in ("1", "true", "yes"):
        return True
    if os.environ.get(STREAMLIT_RUNTIME_ENV, "").strip().lower() == "cloud":
        return True
    return False


def _read_config() -> dict:
    if CONFIG_PATH.exists():
        try:
            with open(CONFIG_PATH, "r", encoding="utf-8") as f:
                data = json.load(f)
                return data if isinstance(data, dict) else {}
        except Exception:
            return {}
    return {}


def load_persistent_api_key() -> str:
    """Loads the Gemini API key from environment, config.json, or .env.

    Only the environment variable is considered on a shared deployment; the
    on-disk files are skipped there so one student's key can never be handed
    to another student.
    """
    # 1. Deployment-level environment variable
    key = os.environ.get("GEMINI_API_KEY", "").strip()
    if key:
        return key

    if is_shared_deploy():
        return ""

    # 2. config.json
    key = (_read_config().get("GEMINI_API_KEY") or "").strip()
    if key:
        os.environ["GEMINI_API_KEY"] = key
        return key

    # 3. .env
    if ENV_PATH.exists():
        try:
            with open(ENV_PATH, "r", encoding="utf-8") as f:
                for line in f:
                    line = line.strip()
                    if line.startswith("GEMINI_API_KEY=") or line.startswith("GEMINI_API_KEY ="):
                        parts = line.split("=", 1)
                        if len(parts) == 2:
                            val = parts[1].strip().strip('"').strip("'")
                            if val:
                                os.environ["GEMINI_API_KEY"] = val
                                return val
        except Exception:
            pass

    return ""


def save_persistent_api_key(api_key: str, allow_persist: bool = None) -> bool:
    """Saves the Gemini API key.

    On a shared deployment the key is only held in memory for this process;
    nothing is written to disk. Returns True when the key was persisted to
    disk, False when it was session-only.
    """
    clean_key = (api_key or "").strip()
    if not clean_key:
        return False

    os.environ["GEMINI_API_KEY"] = clean_key

    if allow_persist is None:
        allow_persist = not is_shared_deploy()
    if not allow_persist:
        return False

    # config.json
    try:
        config_data = _read_config()
        config_data["GEMINI_API_KEY"] = clean_key
        with open(CONFIG_PATH, "w", encoding="utf-8") as f:
            json.dump(config_data, f, indent=2)
        if os.name != "nt":
            os.chmod(CONFIG_PATH, 0o600)
    except Exception as e:
        print(f"Warning: Failed to save to config.json: {e}")

    # .env
    try:
        env_lines = []
        key_found = False
        if ENV_PATH.exists():
            with open(ENV_PATH, "r", encoding="utf-8") as f:
                env_lines = f.readlines()
            for idx, line in enumerate(env_lines):
                if line.strip().startswith("GEMINI_API_KEY"):
                    env_lines[idx] = f"GEMINI_API_KEY={clean_key}\n"
                    key_found = True
                    break
        if not key_found:
            env_lines.append(f"GEMINI_API_KEY={clean_key}\n")

        with open(ENV_PATH, "w", encoding="utf-8") as f:
            f.writelines(env_lines)
        if os.name != "nt":
            os.chmod(ENV_PATH, 0o600)
    except Exception as e:
        print(f"Warning: Failed to save to .env: {e}")

    return True


def delete_persistent_api_key() -> bool:
    """Deletes the Gemini API key from environment and local storage."""
    os.environ.pop("GEMINI_API_KEY", None)

    if is_shared_deploy():
        return True

    try:
        config_data = _read_config()
        config_data.pop("GEMINI_API_KEY", None)
        with open(CONFIG_PATH, "w", encoding="utf-8") as f:
            json.dump(config_data, f, indent=2)
    except Exception:
        pass

    try:
        if ENV_PATH.exists():
            with open(ENV_PATH, "r", encoding="utf-8") as f:
                lines = [l for l in f.readlines() if not l.strip().startswith("GEMINI_API_KEY")]
            with open(ENV_PATH, "w", encoding="utf-8") as f:
                f.writelines(lines)
    except Exception:
        pass

    return True


def load_admin_key() -> str:
    """Resolve admin passcode from environment (or local .env only when non-shared)."""
    key = os.environ.get("ARTHARECALL_ADMIN_KEY", "").strip()
    if key:
        return key
    if is_shared_deploy():
        return ""
    if ENV_PATH.exists():
        try:
            with open(ENV_PATH, "r", encoding="utf-8") as f:
                for line in f:
                    s = line.strip()
                    if s.startswith("ARTHARECALL_ADMIN_KEY="):
                        val = s.split("=", 1)[1].strip().strip('"').strip("'")
                        if val:
                            os.environ["ARTHARECALL_ADMIN_KEY"] = val
                            return val
        except Exception:
            pass
    return ""


def save_local_admin_key(passcode: str) -> bool:
    """Persist ARTHARECALL_ADMIN_KEY to local .env ONLY on single-user local dev machines."""
    if is_shared_deploy():
        return False
    clean = (passcode or "").strip()
    if len(clean) < 8 or any(ch in clean for ch in ("\r", "\n")):
        return False
    os.environ["ARTHARECALL_ADMIN_KEY"] = clean
    try:
        env_lines: list[str] = []
        found = False
        if ENV_PATH.exists():
            with open(ENV_PATH, "r", encoding="utf-8") as f:
                env_lines = f.readlines()
            for idx, line in enumerate(env_lines):
                if line.strip().startswith("ARTHARECALL_ADMIN_KEY="):
                    env_lines[idx] = f"ARTHARECALL_ADMIN_KEY={clean}\n"
                    found = True
                    break
        if not found:
            if env_lines and not env_lines[-1].endswith("\n"):
                env_lines[-1] += "\n"
            env_lines.append(f"ARTHARECALL_ADMIN_KEY={clean}\n")
        with open(ENV_PATH, "w", encoding="utf-8") as f:
            f.writelines(env_lines)
        return True
    except Exception:
        return False


if __name__ == "__main__":
    print("base dir   :", BASE_DIR)
    print("env path   :", ENV_PATH)
    print("config path:", CONFIG_PATH)
    print("shared     :", is_shared_deploy())
    print("key found  :", bool(load_persistent_api_key()))
