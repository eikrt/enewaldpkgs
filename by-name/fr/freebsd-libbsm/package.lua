local freebsd = require("freebsd")

return freebsd.component("lib/libbsm", {
  pname = "freebsd-libbsm",
  freebsd = {
    extraPaths = { "contrib/openbsm" },
  },
  buildInputs = { enewald["freebsd-libpam"] },
})
