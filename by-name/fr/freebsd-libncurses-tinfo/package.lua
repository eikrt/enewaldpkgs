local freebsd = require("freebsd")

return freebsd.component("lib/ncurses/tinfo", {
  pname = "freebsd-libncurses-tinfo",
  freebsd = {
    extraPaths = { "lib/ncurses", "contrib/ncurses", "lib/Makefile.inc" },
  },
  depsBuildBuild = { freebsd.hostTool("cc") },
  preBuild = [[
export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
makeFlagsArray+=("CC_HOST=$CC_FOR_BUILD" "INSTALL=$(type -P binstall)")
flags=()
concatTo flags makeFlags makeFlagsArray
make "${flags[@]}" \
  "CFLAGS=-I$BSDSRCDIR/lib/ncurses/tinfo -I$BSDSRCDIR/contrib/ncurses/ncurses -I$BSDSRCDIR/contrib/ncurses/include -I." \
  ncurses_dll.h make_hash make_keys
]],
})
