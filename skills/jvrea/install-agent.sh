#!/bin/sh
set -eu
source_dir=$(cd "$(dirname "$0")" && pwd)
cd "${1:?Geef de projectmap op}"
mkdir -p .codex/agents
set -C
cat "$source_dir/templates/jvrea.toml" > .codex/agents/jvrea.toml
