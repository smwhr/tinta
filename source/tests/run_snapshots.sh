#!/bin/sh
# Runs every story in source/tests on each Lua interpreter and compares the
# output (stdout + stderr) with tests/snapshots/<story>.txt.
#
# Usage: sh source/tests/run_snapshots.sh
# Interpreters default to: lua5.1 luajit lua5.4. Override with LUA_INTERPRETERS.

set -u

source_dir=$(cd "$(dirname "$0")/.." && pwd)
cd "$source_dir" || exit 1

interpreters=${LUA_INTERPRETERS:-"lua5.1 luajit lua5.4"}
input=$(mktemp)
actual=$(mktemp)
trap 'rm -f "$input" "$actual"' EXIT

# Same input the snapshots were recorded with: ten choices of "1".
yes 1 | head -n 10 > "$input"

failures=0
for interp in $interpreters; do
    if ! command -v "$interp" >/dev/null 2>&1; then
        echo "FAIL $interp: not installed"
        failures=$((failures + 1))
        continue
    fi
    for story in tests/*.lua; do
        name=$(basename "$story" .lua)
        expected="tests/snapshots/$name.txt"
        "$interp" run.lua "$story" < "$input" > "$actual" 2>&1
        rc=$?
        if [ "$rc" -ne 0 ]; then
            echo "FAIL $interp $name: exit status $rc"
            failures=$((failures + 1))
        elif ! cmp -s "$actual" "$expected"; then
            echo "FAIL $interp $name: output differs from $expected"
            diff "$expected" "$actual" | head -n 20
            failures=$((failures + 1))
        else
            echo "PASS $interp $name"
        fi
    done
done

if [ "$failures" -ne 0 ]; then
    echo "$failures failure(s)"
    exit 1
fi
echo "all snapshots match"
