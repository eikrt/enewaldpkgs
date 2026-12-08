local freebsd = require("freebsd")

return freebsd.component("lib/libgeom", {
  pname = "freebsd-libgeom",
  freebsd = {
    outputs = { "out", "man", "debug" },
  },
  buildInputs = { enewald["freebsd-libbsdxml"], enewald["freebsd-libsbuf"] },
  makeFlags = { "SHLIB_MAJOR=1", "STRIP=-s" },
})
