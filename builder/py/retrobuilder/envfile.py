from __future__ import annotations

from pathlib import Path
from typing import Mapping


def _escape(value: str) -> str:
    value = value.replace('\\', '\\\\').replace('"', '\\"')
    return f'"{value}"'

def write_env_file(path: Path, values: Mapping[str, str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('w', encoding='utf-8') as handle:
        for key in sorted(values):
            handle.write(f'{key}={_escape(str(values[key]))}\n')
