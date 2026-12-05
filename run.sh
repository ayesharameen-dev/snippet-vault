#!/usr/bin/env bash
# Build (if needed) and run Snippet Vault
set -e
[ -d out ] || ./build.sh
java -cp out com.snippetvault.SnippetVault
