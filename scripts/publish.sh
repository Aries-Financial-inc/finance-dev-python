#!/usr/bin/env bash

set -euo pipefail

uv run python scripts/prepare_readme.py

uv build
uv publish --trusted-publishing always
