local freebsd = require("freebsd")

return freebsd.component("lib/libnetgraph", {
  pname = "freebsd-libnetgraph",
  freebsd = {
    outputs = { "out", "man", "debug" },
  },
})
