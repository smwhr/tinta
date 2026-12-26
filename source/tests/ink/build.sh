#!/bin/sh
# Rebuilds one Lua test story from its ink source.
# Usage: sh source/tests/ink/build.sh <story>      (e.g. tags, tag_parts)
#
# Compiles tests/ink/<story>.ink with the pinned inkjs compiler, then converts the
# JSON to tests/<story>.lua. Stories listed in tests/ink/README.md as hand-edited
# must not be rebuilt this way.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../.." && pwd)
story=${1:?usage: build.sh <story>}

cd "$here"
[ -d node_modules ] || npm install --silent
json=$(mktemp)
trap 'rm -f "$json"' EXIT
node compile.js "$story.ink" "$json"
bash "$root/json_to_lua.sh" "$json" "$root/source/tests/$story.lua"
echo "wrote source/tests/$story.lua"
