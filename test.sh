#!/usr/bin/env bash
# Build and run the test suite
set -e
./build.sh
java -cp out com.snippetvault.SnippetStoreTest
