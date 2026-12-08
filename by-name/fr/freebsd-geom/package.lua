local freebsd = require("freebsd")

return freebsd.package {
  pname = "freebsd-geom",
  buildInputs = {
    freebsd.library("libgeom"),
    freebsd.library("libmd"),
    freebsd.library("libufs"),
    freebsd.library("libutil"),
    enewald.openssl,
  },
  nativeBuildInputs = { freebsd.tool("install") },
  buildPhase = [[
runHook preBuild
freebsd_source="$NIX_BUILD_TOP/freebsd"
mkdir -p "$freebsd_source"/{lib,sbin,sys/crypto,sys/sys}
(cd "$src"; cp -R --parents lib/Makefile.inc lib/geom sbin/geom sys/conf sys/geom \
  sys/sys/param.h sys/crypto/sha2 sys/opencrypto "$freebsd_source")
chmod -R u+w "$freebsd_source"
export MAKEOBJDIR='${.CURDIR}'
export NIX_CFLAGS_COMPILE="-I$freebsd_source/sys ${NIX_CFLAGS_COMPILE:-}"
]] .. freebsd.make .. [[
flags=(
  "BINDIR=$out/bin" "GEOM_CLASS_DIR=$out/lib/geom" "MANDIR=$out/share/man/man"
  "INSTALL=$(type -P binstall)" NO_FSCHG=yes MKUNPRIVED=yes STRIP=
  LIBGEOM= LIBCRYPTO= LIBMD= LIBUFS= LIBUTIL=
)
freebsdMake lib/geom "${flags[@]}" all
freebsdMake sbin/geom "${flags[@]}" all
runHook postBuild
]],
  installPhase = [[
runHook preInstall
mkdir -p "$out/bin" "$out/lib/geom" "$out/share/man/man8"
freebsdMake lib/geom "${flags[@]}" install
freebsdMake sbin/geom "${flags[@]}" install
runHook postInstall
]],
  meta = {
    description = "Manage FreeBSD GEOM storage classes and partitions",
    homepage = "https://www.freebsd.org/",
    license = "BSD-2-Clause",
    mainProgram = "geom",
  },
}
