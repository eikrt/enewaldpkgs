local freebsd = require("freebsd")

return freebsd.component("lib/libsbuf", {
  pname = "freebsd-libsbuf",
  freebsd = {
    extraPaths = { "sys/kern" },
  },
})
