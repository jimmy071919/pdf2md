#!/usr/bin/env bash
set -euo pipefail

project_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

export MINERU_RUNTIME_ROOT="${MINERU_RUNTIME_ROOT:-$project_root/.mineru}"
export MINERU_HTTP_CLIENT_URL="${MINERU_HTTP_CLIENT_URL:-http://127.0.0.1:1234/v1}"
export MINERU_GRADIO_DEFAULT_BACKEND="${MINERU_GRADIO_DEFAULT_BACKEND:-vlm-http-client}"
export MINERU_GRADIO_HTTP_CLIENT_ONLY="${MINERU_GRADIO_HTTP_CLIENT_ONLY:-true}"

python_executable="$project_root/.venv/bin/python"
if [[ ! -x "$python_executable" ]]; then
    printf 'Missing project virtual environment: %s\n' "$python_executable" >&2
    exit 1
fi

if ! "$python_executable" -c 'import gradio, httpx, loguru' 2>/dev/null; then
    printf 'Web GUI dependencies are missing from .venv. Install them before starting the GUI.\n' >&2
    exit 1
fi

# Use the existing virtual environment. This script never installs packages.
exec "$python_executable" -m mineru.cli.gradio_app \
    --server-name "${MINERU_WEBGUI_HOST:-127.0.0.1}" \
    --server-port "${MINERU_WEBGUI_PORT:-7860}" \
    --enable-http-client true \
    "$@"
