local freebsd = require("freebsd")

return freebsd.component("lib/libkiconv", {
  pname = "freebsd-libkiconv",
  freebsd = {
    extraPaths = { "sys/sys" },
  },
})
