#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

# The adaptation build tools are not vendored; fetch them once.
[ -d build ] || git clone https://gitlab.com/ubports/community-ports/halium-generic-adaptation-build-tools build

# OpenSSL 3 compatibility for the Linux 4.19 scripts/extract-cert host tool.
# Keep the verified define scoped to this build invocation; do not modify build/.
HOSTCFLAGS=-DOPENSSL_ENGINE_STUBS exec ./build/build.sh "$@"
