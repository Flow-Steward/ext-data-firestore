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
  '577720f8e591529bcff7814b062f223078a76c66490ceb3bb9f86916b8478fd2  native/go.mod' \
  'a7b07f6ff4ada6b2df2f0c13629e16e01ee8d6b1f1087358dcf7716a8c1da7e8  native/go.sum' \
  | sha256sum -c -
