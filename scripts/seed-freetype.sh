#!/usr/bin/env bash
# Puts FreeType's source where Zig looks before fetching it, for CI. allyourcodebase/freetype
# (through weeoui and zig-sdl3) fetches it from download.savannah.gnu.org, whose TLS Zig's client
# fails (TlsInitializationFailed), so curl downloads it into the project's zig-pkg/<hash>.
# ponytail: pinned to freetype 2.14.3's hash; drop this when allyourcodebase/freetype moves off
# savannah or Zig's TLS client handles it.
set -euo pipefail
dir=zig-pkg/N-V-__8AAJo-LAHFNfa0p0oMQqmwlBEAZMOeo03azXgrKLTT
mkdir -p "$dir"
curl -fsSL --retry 3 https://download.savannah.gnu.org/releases/freetype/freetype-2.14.3.tar.xz | tar -xJ --strip-components=1 -C "$dir"
