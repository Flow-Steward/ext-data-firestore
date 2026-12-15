#!/bin/sh
set -eu
mkdir -p /out/scripts
sh /input/scripts/install-go-toolchain.sh /out/scripts/go-toolchain-selected.json
cp -a /upstream /src
cd /src
git apply /input/scripts/patches/0000-security-baseline.patch
printf '%s\n' 'e6ca7123d875f91da388a6dd04eaddb2665f96cc869bc5daaa4abe8cafefff34  go.mod' 'd6643c4cb17d39a4643a0edd2f4eeb9dac6e42ab00c531100ddaf3aef69e981b  go.sum' | sha256sum -c -
export GOFLAGS=-mod=readonly GOTOOLCHAIN=local GOMAXPROCS=2
export GOMODCACHE=/go/pkg/mod GOCACHE=/root/.cache/go-build
test "$(go version | cut -d ' ' -f 3)" = go1.27.5
git apply /input/scripts/patches/0000-approved-prebuilt-profiles.patch
cp -a /input/native /src/managed-firestore
sha256sum go.mod go.sum > /tmp/fs-module-lock
go test -p 1 ./managed-firestore -count=1
export SOURCE_DATE_EPOCH=1796965535
for target in linux-amd64 linux-arm64; do
 arch=${target#linux-}
 mkdir -p /out/bin/$target
 CGO_ENABLED=0 GOOS=linux GOARCH=$arch go build -p 1 -trimpath -buildvcs=false -ldflags "-s -w -buildid= -X github.com/googleapis/mcp-toolbox/cmd.buildType=flowsteward.firestore -X github.com/googleapis/mcp-toolbox/cmd.commitSha=a06773c5df4df550eec0bc52e43f3d336a70c5b5" -o /out/bin/$target/toolbox ./managed-firestore
 chmod 0755 /out/bin/$target/toolbox
 echo "[PASS] $target $(stat -c %s /out/bin/$target/toolbox) bytes"
done
sha256sum -c /tmp/fs-module-lock
