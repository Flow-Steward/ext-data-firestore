#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  '3ef59e0c5b0cd005e5ce6d2c6e987eb7eb2c7a58ad438f0b72837d6485341ce4  go.mod' \
  '2a56a5140917b0a1217cb984eaf2bcc2f5f825d8c12388f746ece792dffd444b  go.sum' \
  | sha256sum -c -
