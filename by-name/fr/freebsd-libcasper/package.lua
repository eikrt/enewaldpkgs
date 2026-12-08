local freebsd = require("freebsd")

return freebsd.component("lib/libcasper/libcasper", {
  pname = "freebsd-libcasper",
  freebsd = {
    extraPaths = { "lib/Makefile.inc", "lib/libcasper" },
  },
  buildInputs = { enewald["freebsd-libnv"] },
  makeFlags = { "STRIP=-s", "CFLAGS=-DWITH_CASPER" },
  postInstall = [[
flags=()
concatTo flags makeFlags makeFlagsArray
services="$BSDSRCDIR/lib/libcasper/services"
make -C "$services" "${flags[@]}" "CFLAGS=-DWITH_CASPER -I$out/include"
make -C "$services" "${flags[@]}" install
]],
})
