#!/bin/bash

# You can pass the binary name as the first argument, or use OPENCODE_BIN_NAME environment variable.
BIN_NAME="${1:-${OPENCODE_BIN_NAME:-opencode}}"

export OPENCODE_BIN_NAME="$BIN_NAME"

echo "Building custom binary: $BIN_NAME"

bun run script/build.ts "${@:2}"
