#!/bin/sh
set -eu
mkdir -p /out/scripts
sh /input/scripts/install-go-toolchain.sh /out/scripts/go-toolchain-selected.json
cp -a /upstream /src
cd /src
git apply /input/scripts/patches/0000-security-baseline.patch
printf '%s\n' '577720f8e591529bcff7814b062f223078a76c66490ceb3bb9f86916b8478fd2  go.mod' 'a7b07f6ff4ada6b2df2f0c13629e16e01ee8d6b1f1087358dcf7716a8c1da7e8  go.sum' | sha256sum -c -
export GOFLAGS=-mod=readonly GOTOOLCHAIN=local GOMAXPROCS=2
export GOMODCACHE=/go/pkg/mod GOCACHE=/root/.cache/go-build
test "$(go version | cut -d ' ' -f 3)" = go1.27.5
git apply /input/scripts/patches/0000-approved-prebuilt-profiles.patch
cp -a /input/native /src/managed-firestore
sha256sum go.mod go.sum > /tmp/fs-module-lock
go test -p 1 ./managed-firestore -count=1
export SOURCE_DATE_EPOCH=1797561391
for target in linux-amd64 linux-arm64; do
 arch=${target#linux-}
 mkdir -p /out/bin/$target
 CGO_ENABLED=0 GOOS=linux GOARCH=$arch go build -p 1 -trimpath -buildvcs=false -ldflags "-s -w -buildid= -X github.com/googleapis/mcp-toolbox/cmd.buildType=flowsteward.firestore -X github.com/googleapis/mcp-toolbox/cmd.commitSha=546b0a379687e9128fd5016205992b290969e7cf" -o /out/bin/$target/toolbox ./managed-firestore
 chmod 0755 /out/bin/$target/toolbox
 echo "[PASS] $target $(stat -c %s /out/bin/$target/toolbox) bytes"
done
sha256sum -c /tmp/fs-module-lock
