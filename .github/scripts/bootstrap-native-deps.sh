#!/usr/bin/env bash
set -euo pipefail

# GitHub-generated source archives omit submodule gitlink SHAs. This script
# restores the upstream native projects. Once a `native-deps.lock` file is
# committed, its exact commit IDs are checked out for repeatable builds.
LOCK_FILE="${PWD}/native-deps.lock"
INPUT_LOCK="${RUNNER_TEMP:-/tmp}/era-native-deps.lock.input"
if [ -f "$LOCK_FILE" ]; then
  cp "$LOCK_FILE" "$INPUT_LOCK"
else
  : > "$INPUT_LOCK"
fi
printf '# Native source revisions resolved by the ERA Android build. Commit this file to pin them.\n' > "$LOCK_FILE"

locked_ref() {
  local path="$1"
  awk -F= -v key="$path" '$1 == key { print $2; exit }' "$INPUT_LOCK"
}

clone_repo() {
  local path="$1"
  local url="$2"
  local ref
  ref="$(locked_ref "$path")"
  rm -rf "$path"
  if [ -n "$ref" ] && [ "$ref" != "UNPINNED" ]; then
    git init "$path"
    git -C "$path" remote add origin "$url"
    git -C "$path" fetch --depth 1 origin "$ref"
    git -C "$path" checkout --detach FETCH_HEAD
  else
    git clone --depth 1 "$url" "$path"
  fi
  local sha
  sha="$(git -C "$path" rev-parse HEAD)"
  printf '%s=%s\n' "$path" "$sha" | tee -a "$LOCK_FILE"
}

clone_repo glfw https://github.com/MojoLauncher/glfw.git
clone_repo mojoexec https://github.com/MojoLauncher/mojoexec.git
clone_repo sdl https://github.com/MojoLauncher/MojoSDL.git
clone_repo NoBlocklist https://github.com/MojoLauncher/NoBlocklist.git
