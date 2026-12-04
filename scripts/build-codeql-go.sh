#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  '1c1e7c810bed89db694987ac6d89d007cef5c75c99a9898dbc1a506e74f8307c  go.mod' \
  '4f8b17e44c02221f74e1b7286dd4ef752de27a993b2cbd70c559589030315e74  go.sum' \
  | sha256sum -c -
