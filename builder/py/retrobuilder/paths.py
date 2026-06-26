from __future__ import annotations

from pathlib import Path


def project_root_from(start: Path) -> Path:
    current = start.resolve()
    for candidate in (current, *current.parents):
        if (candidate / 'builder' / 'py').exists() and (candidate / 'profiles').exists():
            return candidate
    raise RuntimeError(f'Could not locate project root from {start}')


def feature_dir(root: Path, name: str) -> Path:
    return root / 'features' / name


def base_dir(root: Path, name: str) -> Path:
    return root / 'bases' / name


def profile_file(root: Path, name: str) -> Path:
    return root / 'profiles' / f'{name}.py'


def feature_artifacts_dir(root: Path, name: str) -> Path:
    return root / 'artifacts' / 'features' / name


def base_artifacts_dir(root: Path, name: str) -> Path:
    return root / 'artifacts' / 'bases' / name


def profile_artifacts_dir(root: Path, name: str) -> Path:
    return root / 'artifacts' / 'profiles' / name
