#!/usr/bin/env bash
# Downloads the pinned cpp-3d-styles skill (~55 MB) outside this repo, once,
# and prints the folder of the full skill.
set -euo pipefail
sha=21d98c164488e72c8a36d21b4824247d39ea9118
dest="${XDG_CACHE_HOME:-$HOME/.cache}/cpp-3d-styles/$sha"
if [ ! -f "$dest/.complete" ]; then
  rm -rf "$dest"
  mkdir -p "$dest"
  git -C "$dest" init -q
  git -C "$dest" remote add origin https://github.com/petergpt/cpp-3d-styles
  git -C "$dest" fetch -q --depth 1 origin "$sha"
  git -C "$dest" checkout -q FETCH_HEAD
  touch "$dest/.complete"
fi
echo "$dest/skills/code-to-video-cpp"
