local freebsd = require("freebsd")

return freebsd.component("stand/efi", {
  pname = "freebsd-stand-efi",
  freebsd = {
    extraPaths = {
      "contrib/bzip2", "contrib/llvm-project/compiler-rt/lib/builtins", "contrib/lua",
      "contrib/pnglite", "contrib/terminus", "include", "lib/libc", "lib/liblua", "libexec/flua",
      "stand", "sys",
    },
  },
  buildInputs = { freebsd.tool("include") },
  nativeBuildInputs = { freebsd.tool("vtfontcvt"), freebsd.tool("elfcopy") },
  hardeningDisable = { "stackprotector", "fortify" },
  makeFlags = { "STRIP=-s", "MK_MAN=no" },
  postPatch = [[
substituteInPlace stand/defs.mk --replace-fail /bin/pwd "$(type -P pwd)"

# EFI_ERROR needs the full EFI_STATUS to detect unsupported whole-disk handles.
sed -i '/EFI_PARTITION_INFO \*partinfo;/{n;s/int status;/EFI_STATUS status;/;}' stand/efi/libefi/efipart.c
grep -A1 'EFI_PARTITION_INFO \*partinfo;' stand/efi/libefi/efipart.c | grep -q 'EFI_STATUS status;'
]],
  preBuild = [[
export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/sys/sys -I$BSDSRCDIR/sys/$MACHINE_ARCH/include -fno-stack-protector"
objcopy=$(type -P "${STRIPBIN%strip}objcopy")
makeFlagsArray+=("OBJCOPY=$objcopy")

flags=()
concatTo flags makeFlags makeFlagsArray
for lib in libsa libsa32 ficl liblua liblua32; do
  make -C "$BSDSRCDIR/stand/$lib" "${flags[@]}"
done
case "$MACHINE" in
  arm64|riscv)
    mkdir -p "$BSDSRCDIR/lib/libfdt"
    make -C "$BSDSRCDIR/stand/fdt" "${flags[@]}"
    ;;
esac
]],
  postInstall = [[
mkdir -p "$out/bin/lua"
cp "$BSDSRCDIR"/stand/lua/*.lua "$out/bin/lua"
cp -r "$BSDSRCDIR/stand/defaults" "$out/bin/defaults"
]],
  meta = {
    description = "FreeBSD UEFI boot loader with Lua scripts",
    homepage = "https://www.freebsd.org/",
    license = "BSD-2-Clause",
  },
})
