local freebsd = require("freebsd")

return freebsd.component("lib/msun", {
  pname = "freebsd-msun",
  freebsd = {
    extraPaths = { "lib/libc", "contrib/arm-optimized-routines/math" },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
})
