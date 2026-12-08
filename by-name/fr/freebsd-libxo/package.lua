local freebsd = require("freebsd")

return freebsd.component("lib/libxo", {
  pname = "freebsd-libxo",
  freebsd = {
    extraPaths = { "contrib/libxo" },
  },
  buildInputs = { enewald["freebsd-libutil"] },
})
