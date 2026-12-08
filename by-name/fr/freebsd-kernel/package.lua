local freebsd = require("freebsd")

return freebsd.component("sys", {
  pname = "freebsd-kernel",
  freebsd = {
    extraPaths = { "include" },
    outputs = { "out", "debug" },
    skipIncludes = true,
  },
  nativeBuildInputs = {
    freebsd.hostTool("gawk"), freebsd.hostTool("dtc"), freebsd.tool("config"), freebsd.tool("rpcgen"),
    freebsd.tool("file2c"), freebsd.tool("bintrans"), freebsd.tool("xargs-j"),
    freebsd.tool("kldxref"), freebsd.tool("ctfconvert"), freebsd.tool("ctfmerge"),
  },
  hardeningDisable = { "pic", "stackprotector" },
  env = {
    FREEBSD_KERNEL_CONFIG = "GENERIC",
    -- The kernel uses --dynamic-linker /red/herring.
    NIX_ENFORCE_PURITY = "0",
    CWARNEXTRA = "-Wno-error=shift-negative-value -Wno-address-of-packed-member",
    NIX_CFLAGS_COMPILE = table.concat({
      "-fno-stack-protector", "-Wno-unneeded-internal-declaration", "-Wno-default-const-init-field-unsafe",
      "-Wno-uninitialized-const-pointer", "-Wno-format", "-Wno-sometimes-uninitialized", "-Wno-unused-function",
    }, " "),
  },
  postPatch = [=[
substituteInPlace sys/contrib/dev/acpica/acpica_prep.sh --replace-warn 'xargs -J' 'xargs-j '
for f in sys/conf/*.mk; do
  substituteInPlace "$f" --replace-quiet 'KERN_DEBUGDIR}${' 'KERN_DEBUGDIR_'
done

if [ -n "${FREEBSD_KERNEL_MODULES:-}" ]; then
  # Treat a GNU ABI note that ends at the PT_NOTE boundary as a Linux note.
  substituteInPlace sys/kern/imgact_elf.c --replace-fail \
    'note->n_descsz >= (const char *)note_end' 'note->n_descsz > (const char *)note_end'
fi
]=],
  configurePhase = [[
runHook preConfigure
cd "$BSDSRCDIR/sys/$MACHINE/conf"
if [ -n "${FREEBSD_KERNEL_EXTRA:-}" ]; then
  printf '%s\n' "$FREEBSD_KERNEL_EXTRA" >> "$FREEBSD_KERNEL_CONFIG"
fi
config "$FREEBSD_KERNEL_CONFIG"
cd "../compile/$FREEBSD_KERNEL_CONFIG"

makeFlagsArray+=("AWK=$(command -v gawk)" XARGS_J=xargs-j
  "KODIR=$out/kernel" "KMODDIR=$out/kernel" "DTBDIR=$out/dtb" "DTBODIR=$out/dtb/overlays"
  "KERN_DEBUGDIR=$debug/lib/debug" "KERN_DEBUGDIR_KODIR=$debug/lib/debug/kernel"
  "KERN_DEBUGDIR_KMODDIR=$debug/lib/debug/kernel")
if [ -n "${FREEBSD_KERNEL_MODULES:-}" ]; then
  makeFlagsArray+=("MODULES_OVERRIDE=$FREEBSD_KERNEL_MODULES")
else
  makeFlagsArray+=(NO_MODULES=yes)
fi
runHook postConfigure
]],
  meta = {
    description = "FreeBSD kernel and modules",
    homepage = "https://www.freebsd.org/",
    license = "BSD-2-Clause",
  },
})
