#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing uv"
# Docs: https://docs.astral.sh/uv/getting-started/installation/
curl -LsSf https://astral.sh/uv/install.sh | sh

echo "==> Versions"
#"$HOME/.local/bin/uv" --version || true
uv --version || true
#"$HOME/.local/bin/claude" --version || true
claude --version || true

echo "==> Done"
