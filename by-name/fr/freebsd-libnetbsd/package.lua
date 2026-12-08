local freebsd = require("freebsd")

return freebsd.component("lib/libnetbsd", {
  pname = "freebsd-libnetbsd",
  freebsd = {
    keepStatic = true,
  },
  makeFlags = { "STRIP=-s", "MK_WERROR=no" },
})
