local freebsd = require("freebsd")

return freebsd.component("lib/libexpat", {
  pname = "freebsd-libbsdxml",
  freebsd = {
    extraPaths = { "contrib/expat" },
    outputs = { "out", "debug" },
  },
})
