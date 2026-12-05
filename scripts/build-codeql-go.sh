#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  'fb078f33ee0692b511ed89a7ca6d758bf0d79ffb5c9fe4e387269a445d1926c0  go.mod' \
  '28de9c975c8b127623b2d92b9e23152ab00c084c8da446e36efdbf9d45655c29  go.sum' \
  | sha256sum -c -
