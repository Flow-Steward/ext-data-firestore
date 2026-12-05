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
  'fb078f33ee0692b511ed89a7ca6d758bf0d79ffb5c9fe4e387269a445d1926c0  native/go.mod' \
  '28de9c975c8b127623b2d92b9e23152ab00c084c8da446e36efdbf9d45655c29  native/go.sum' \
  | sha256sum -c -
