local freebsd = require("freebsd")

return freebsd.component("lib/libnv", {
  pname = "freebsd-libnv",
  freebsd = {
    extraPaths = { "sys/contrib/libnv", "sys/sys" },
  },
})
