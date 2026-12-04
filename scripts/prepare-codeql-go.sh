#!/usr/bin/env bash
set -euo pipefail
upstream_commit=$(python3 - <<'PYTHON'
import json
import re
from pathlib import Path
commit = json.loads(Path("scripts/build-config.json").read_text())["upstream_commit"]
if not isinstance(commit, str) or re.fullmatch(r"[0-9a-f]{40}", commit) is None:
    raise SystemExit("The upstream commit must be a full 40-character SHA.")
print(commit)
PYTHON
)
for module_file in go.mod go.sum; do
  curl --fail --show-error --silent --location \
    --proto '=https' --proto-redir '=https' \
    --connect-timeout 10 --max-time 60 \
    --retry 3 --retry-max-time 180 --max-filesize 2097152 \
    "https://raw.githubusercontent.com/googleapis/mcp-toolbox/$upstream_commit/$module_file" \
    --output "native/$module_file"
done
git apply --directory=native scripts/patches/0000-security-baseline.patch
printf '%s\n' \
  '1c1e7c810bed89db694987ac6d89d007cef5c75c99a9898dbc1a506e74f8307c  native/go.mod' \
  '4f8b17e44c02221f74e1b7286dd4ef752de27a993b2cbd70c559589030315e74  native/go.sum' \
  | sha256sum -c -
