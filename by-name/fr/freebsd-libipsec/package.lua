local freebsd = require("freebsd")

return freebsd.component("lib/libipsec", {
  pname = "freebsd-libipsec",
  nativeBuildInputs = { freebsd.hostTool("byacc"), freebsd.hostTool("flex") },
})
