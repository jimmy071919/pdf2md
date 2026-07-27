# Copyright (c) Opendatalab. All rights reserved.
"""Paths for files created while MinerU is running."""

import os
from pathlib import Path


def get_runtime_root() -> Path:
    """Return the project-local directory used for caches and temporary files."""
    return Path(os.getenv("MINERU_RUNTIME_ROOT", Path.cwd() / ".mineru")).resolve()


def get_runtime_path(*parts: str) -> Path:
    path = get_runtime_root().joinpath(*parts)
    path.mkdir(parents=True, exist_ok=True)
    return path


def configure_runtime_paths() -> None:
    """Keep MinerU and dependency runtime files under the project directory."""
    runtime_root = get_runtime_path()
    temp_dir = get_runtime_path("tmp")
    hf_home = get_runtime_path("huggingface")

    os.environ["TMPDIR"] = str(temp_dir)
    os.environ["TEMP"] = str(temp_dir)
    os.environ["TMP"] = str(temp_dir)
    os.environ["XDG_CACHE_HOME"] = str(get_runtime_path("cache"))
    os.environ["HF_HOME"] = str(hf_home)
    os.environ["HUGGINGFACE_HUB_CACHE"] = str(hf_home / "hub")
    os.environ["MODELSCOPE_CACHE"] = str(get_runtime_path("modelscope"))
    os.environ["TORCH_HOME"] = str(get_runtime_path("torch"))
    os.environ["MINERU_TOOLS_CONFIG_JSON"] = str(runtime_root / "mineru.json")
