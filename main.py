"""Entrypoint shim for FastAPI Cloud CLI (`fastapi run`), which checks main.py before app.py."""

from api import app  # noqa: F401
