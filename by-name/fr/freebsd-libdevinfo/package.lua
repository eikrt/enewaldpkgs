local freebsd = require("freebsd")

-- The device tree (devinfo(3)); libudev-devd uses it for PCI devices.
return freebsd.component("lib/libdevinfo", {
  pname = "freebsd-libdevinfo",
  freebsd = {
    outputs = { "out", "man", "debug" },
  },
})
