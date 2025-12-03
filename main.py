"""CLI-обёртка для запуска из корня проекта."""

from __future__ import annotations

from src.main import main as run

if __name__ == "__main__":
    raise SystemExit(run())
