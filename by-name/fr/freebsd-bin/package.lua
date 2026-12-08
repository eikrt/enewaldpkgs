local freebsd = require("freebsd")

return freebsd.component("bin", {
  pname = "freebsd-bin",
  freebsd = {
    extraPaths = {
      "sys/conf", "sys/sys/param.h", "contrib/sendmail",
      "contrib/tcsh", "usr.bin/printf", "lib/libsm",
    },
    skipIncludes = true,
  },
  buildInputs = {
    freebsd.library("libjail"),
    freebsd.library("libnetbsd"),
    freebsd.library("libcapsicum"),
    freebsd.library("libcasper"),
    freebsd.library("libxo"),
    freebsd.library("libkvm"),
    freebsd.library("libncurses-tinfo"),
    freebsd.library("libedit"),
    freebsd.library("libutil"),
    freebsd.library("msun"),
    freebsd.library("libcrypt"),
  },
  depsBuildBuild = { freebsd.hostTool("cc") },
  nativeBuildInputs = {
    freebsd.hostTool("byacc"),
    freebsd.tool("install"),
    freebsd.tool("gencat"),
    freebsd.tool("tsort"),
    freebsd.tool("lorder"),
  },
  makeFlags = {
    "NO_FSCHG=yes", "MKUNPRIVED=yes", "STRIP=",
    "LIBEDIT=", "LIBJAIL=", "LIBKVM=", "LIBM=", "LIBUTIL=", "LIBXO=",
    "LIBTERMCAPW=", "LIBCRYPT=", "LIBTINFOW=", "LIBCASPER=", "LIBCAP_FILEARGS=",
    "LIBNV=", "LIBNETBSD=",
  },
  postPatch = [=[
# sys/param.h's BSD macro collides with stty's line-discipline enum.
sed -i -E '/^#define[[:space:]]+BSD[[:space:]]/d' sys/sys/param.h
# The image already exposes these /usr/bin aliases through its link farm.
sed -i '/^SYMLINKS[+]*=/d' bin/*/Makefile

# Adapt the host tools' shell scripts to Linux.
if [ "$(uname -s)" = Linux ]; then
  sed -i -e 's/date -ur \$SOURCE_DATE_EPOCH/date -d @$SOURCE_DATE_EPOCH/' sys/conf/newvers.sh
  sed -i -e 's/mktemp -t ka/mktemp -t kaXXXXXX/' bin/sh/mkbuiltins bin/sh/mktokens
fi
]=],
  preBuild = [[
export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys ${NIX_CFLAGS_COMPILE:-} -Wno-unterminated-string-initialization"
if [ -z "${MAKEOBJDIRPREFIX:-}" ]; then
  export MAKEOBJDIR='${.CURDIR}'
  makeFlagsArray+=("OBJTOP=$BSDSRCDIR" "ROOTDIR=$out/root" "INSTALL=$(type -P binstall)")
fi
mkdir -p "$out/bin" "$out/etc" "$out/root"
flags=()
concatTo flags makeFlags makeFlagsArray
make -C "$BSDSRCDIR/lib/libsm" "${flags[@]}" all

# These executables generate source files during the build and run on the build host.
generator_flags=("CC=$CC_FOR_BUILD" MK_PIE=no LDFLAGS=
  'CFLAGS=-D__unused= -D__printf0like\(a,b\)= -D__dead2=')
make -C "$BSDSRCDIR/bin/sh" "${flags[@]}" "${generator_flags[@]}" mksyntax mknodes
make -C "$BSDSRCDIR/bin/csh" "${flags[@]}" "${generator_flags[@]}" \
  "CFLAGS+=-I$BSDSRCDIR/bin/csh -I$BSDSRCDIR/contrib/tcsh -I." gethost
]],
  meta = {
    description = "FreeBSD base shell and commands from the bin source tree",
    homepage = "https://www.freebsd.org/",
    license = "BSD-2-Clause",
    mainProgram = "sh",
  },
})
