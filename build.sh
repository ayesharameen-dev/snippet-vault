#!/usr/bin/env bash
# Compile the project into ./out
set -e
rm -rf out && mkdir -p out
javac -d out src/main/java/com/snippetvault/*.java src/test/java/com/snippetvault/*.java
echo "Build successful."
