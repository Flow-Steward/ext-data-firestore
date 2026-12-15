#!/usr/bin/env bash
set -euo pipefail
go build -p 1 -buildvcs=false -o "$RUNNER_TEMP/firestore-codeql" .
printf '%s\n' \
  'e6ca7123d875f91da388a6dd04eaddb2665f96cc869bc5daaa4abe8cafefff34  go.mod' \
  'd6643c4cb17d39a4643a0edd2f4eeb9dac6e42ab00c531100ddaf3aef69e981b  go.sum' \
  | sha256sum -c -
