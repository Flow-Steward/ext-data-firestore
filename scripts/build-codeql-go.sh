#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  'ac176a2388aa8772e992f000bf4b8d98230e0c6a10cfec1d3ac8d93d64c24901  go.mod' \
  '56e84e5d52f77d6324e32ea505211ab5aa8d0316dd85b0b735f84327bd2ca8be  go.sum' \
  | sha256sum -c -
