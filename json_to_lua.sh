#!/bin/bash

# Converts compiled ink JSON to a Lua table.
#
# Whole-number floats ("1.0" in JSON written by the C# compiler) become "1.0f" strings,
# which Tinta reads as floats. Without this they would load as ints, since Lua 5.1 and
# LuaJIT have no int/float distinction. Quoted strings are skipped, so story text is
# never changed.
#
# Usage: json_to_lua.sh story.json story.lua

echo -n "return " > $2
cat $1 | sed '1s/^\xEF\xBB\xBF//' \
  | perl -pe 's/("(?:[^"\\]|\\.)*")|(?<![\w.])(-?\d+)\.0+(?![\w.])/defined $1 ? $1 : "\"$2.0f\""/ge' \
  | sed "s/\[/{/g" \
  | sed "s/null]/\"TERM\"]/g" \
  | sed "s/]/}/g" \
  | sed "s/\"\([^\"]*\)\":/[\"\1\"] = /g" >> $2
