local freebsd = require("freebsd")

return freebsd.component("lib/libusbhid", {
  pname = "freebsd-libusbhid",
  freebsd = {
    outputs = { "out", "man", "debug" },
  },
})
