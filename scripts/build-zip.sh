#!/usr/bin/env bash
# Builds rentify-properties-skill.zip (the skill folder, for upload on claude.ai) at the repo root.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/rentify-properties-skill.zip"
rm -f "$out"
cd "$root/plugins/rentify-properties/skills"
zip -qrX "$out" rentify-properties -x '*.DS_Store'
echo "wrote $out"
