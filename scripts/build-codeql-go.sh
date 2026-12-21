#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  '577720f8e591529bcff7814b062f223078a76c66490ceb3bb9f86916b8478fd2  go.mod' \
  'a7b07f6ff4ada6b2df2f0c13629e16e01ee8d6b1f1087358dcf7716a8c1da7e8  go.sum' \
  | sha256sum -c -
