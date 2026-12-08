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
