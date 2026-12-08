local freebsd = require("freebsd")

return freebsd.component("lib/libedit", {
  pname = "freebsd-libedit",
  freebsd = {
    extraPaths = { "contrib/libedit" },
  },
  buildInputs = { enewald["freebsd-libncurses-tinfo"] },
})
