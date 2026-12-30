#!/usr/bin/env bash
# Rebuild web/doctor.js from the MoonBit source and re-apply the license
# header (scripts/doctor-js-header.txt). The generated file contains MoonBit
# core library code, so the Apache License 2.0 attribution header must be
# present in every distributed copy; see NOTICE and LICENSES/Apache-2.0.txt.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.moon/bin:$PATH"
moon build --target js --release cmd/web
cat scripts/doctor-js-header.txt _build/js/release/build/cmd/web/web.js > web/doctor.js
echo "web/doctor.js rebuilt with license header"
