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
  'e6ca7123d875f91da388a6dd04eaddb2665f96cc869bc5daaa4abe8cafefff34  native/go.mod' \
  'd6643c4cb17d39a4643a0edd2f4eeb9dac6e42ab00c531100ddaf3aef69e981b  native/go.sum' \
  | sha256sum -c -
