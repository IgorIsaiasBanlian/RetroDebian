from __future__ import annotations

from dataclasses import asdict, dataclass, field
from typing import Any, Mapping


@dataclass(frozen=True)
class DockerStageSpec:
    image: str = ""
    dockerfile: str = ""
    docker_context: str = "."

    def is_set(self) -> bool:
        return bool(self.image or self.dockerfile)


@dataclass(frozen=True)
class ModuleSpec:
    description: str = ""
    parent: str = ""
    docker_overrides: Mapping[str, DockerStageSpec] = field(default_factory=dict)
    config: Mapping[str, Any] = field(default_factory=dict)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


@dataclass(frozen=True)
class BaseSpec(ModuleSpec):
    arch: str = "i386"
    distribution: str = "etch"
    apt: str = "apt"
    apt_options: str = "--yes --force-yes"
    apt_secure: bool = False
    apt_recommends: bool = False
    repo_url: str = "http://archive.debian.org/debian/"
    security_repo_url: str = "http://archive.debian.org/debian-security/"
    linux_packages: str = "squashfs-modules linux-image"
    packages_lists: str = ""
    binary_images: str = "iso"
    iso_application: str = "RetroDebian"
    hostname: str = "RetroDebian"
    bootappend_live: str = ""
    union_filesystem: str = "unionfs"
    username: str = "bob"

@dataclass(frozen=True)
class FeatureSpec(ModuleSpec):
    pass


@dataclass(frozen=True)
class ProfileSpec:
    base: str
    features: tuple[str, ...] = ()
    edition: str = ""
    description: str = ""
    splash: str = ""
    config: Mapping[str, Any] = field(default_factory=dict)

    def __post_init__(self) -> None:
        if not isinstance(self.features, tuple):
            object.__setattr__(self, "features", tuple(self.features))

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)
