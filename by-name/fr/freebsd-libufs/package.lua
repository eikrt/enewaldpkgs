local freebsd = require("freebsd")

return freebsd.component("lib/libufs", {
  pname = "freebsd-libufs",
  freebsd = {
    extraPaths = { "sys/libkern", "sys/ufs" },
  },
})
