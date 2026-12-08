# FreeBSD bootstrap recipes

These recipes build the FreeBSD 15.0 sysroot, compiler runtimes, build tools
and image utilities from the pinned FreeBSD source. The bridge overlays them
before nixpkgs constructs the FreeBSD cross compiler. This lets the compiler
use the local sysroot while native Enewald packages continue to use Nix's
generic stdenv and compiler wrappers.

The bootstrap graph was imported from nixpkgs at
`6510408d147d8c5e6d76043e899e9251756f6a75`. Its source filters, patches, hooks
and package names are preserved for derivation compatibility. Keep bootstrap
variants such as the host libmd and the target libc inputs distinct from the
corresponding userland recipes in `by-name`.
