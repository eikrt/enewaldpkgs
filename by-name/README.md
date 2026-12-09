# Native Enewald Recipes (`pkgs/by-name`)

This directory holds native Enewald recipes sharded by package name, following
the `NixOS/nixpkgs` RFC 140 layout:

```
pkgs/by-name/<shard>/<name>/package.lua
```

- `<shard>` is the first two lowercase ASCII characters of `<name>` (or one
  character for single-character package names), e.g. `he/hello/package.lua` or
  `ut/util-linux/package.lua`.
- Each `package.lua` returns `std.package { ... }`.
- Sibling files (such as patches) inside `<shard>/<name>/` can be referenced
  from `package.lua` via `std.path("<file>")`.
- Shared Lua helper modules inside the collection can be loaded with
  `require("<module>")`.

## Licenses

`meta.license` is the license of the packaged software (the recipes
themselves are MIT, see `REUSE.toml`). Use SPDX identifiers, and a list when
the installed files combine several licenses (they all apply), e.g.
`{ "MIT", "Unicode-3.0" }` for a program that compiles in Unicode data
tables. A dual license is one entry with `OR`:
`"GPL-2.0-or-later OR XFree86-1.0"` (any one option applies). Check the files that end up in the build, not just the top-level
`LICENSE`: vendored headers and generated tables count, test data does not.
Prefer build options that leave out code under a stricter or unclear
license (as `libudev-devd` does with `-Denable-gpl=false` and `fcft` with
`-Dsvg-backend=none`). An identifier nixpkgs' license table lacks must be
added to `extraLicenses` in enewald's `bridge.nix` after review; any other
unknown identifier counts as unfree and stops the evaluation.
