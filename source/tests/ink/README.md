# Ink test sources

Each `.ink` file here is the source of the Lua story with the same name in `source/tests/`
(`tags.ink` builds `source/tests/tags.lua`).

## Rebuilding a story

From the repository root (the compiler is pinned in `package.json`):

    sh source/tests/ink/build.sh tags

The first run installs the pinned inkjs compiler into `source/tests/ink/node_modules`
(ignored by git). Then record the output and check the suite:

    sh source/tests/run_snapshots.sh

## Things to know

- Scripted input for a story goes in `source/tests/<story>.input`.
- The expected output of most stories was cross-checked with the inkjs runtime.
  Two are exceptions and are recorded from Tinta itself:
  - `list_random`: inkjs (like ink's C# runtime) uses .NET `System.Random`, so the
    values differ. The snapshot only checks that output is repeatable.
  - `list_ties`: the same, but it checks that equal-valued items give a stable pick.
- The inkjs compiler writes whole-number floats as plain numbers (`1.0` becomes `1`), so
  stories should not depend on that distinction. Use parentheses for mixed arithmetic:
  the compiler groups `a * b / c` as `a * (b / c)`.
