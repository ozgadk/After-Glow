---
name: code-to-video-cpp
description: Make short 3D films and video clips in C++ from a library of 630 visual styles (petergpt/cpp-3d-styles). Use to find a style or recipe, adapt its C++ source, or animate, render and revise an original clip as MP4.
---

# Code to Video (C++): loader

The full skill is about 55 MB, so it is not stored in this repo. Source:
https://github.com/petergpt/cpp-3d-styles (MIT), pinned in `scripts/fetch.sh`.

1. Run `bash scripts/fetch.sh` from this folder. It downloads the skill once per
   machine and prints the full skill's folder.
2. Read `SKILL.md` in that folder and follow it, running its commands from there.
   For example: `python3 scripts/styles.py find "rain soaked neon reflections"`.
3. Work outside the After-Glow checkout (e.g. the scratchpad). Never commit frames,
   builds or extracted studies; add only a finished file the user wants on the site.

Rendering needs `clang++` (C++20), `ffmpeg` and Python 3.9+.

The full skill asks for an independent review by a specific external model and
plugin. If it isn't available, inspect the frames yourself and tell the user that
the independent review was not done.
