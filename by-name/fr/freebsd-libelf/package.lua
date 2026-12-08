local freebsd = require("freebsd")

return freebsd.component("lib/libelf", {
  pname = "freebsd-libelf",
  freebsd = {
    extraPaths = { "lib/libc", "contrib/elftoolchain", "sys/sys" },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  nativeBuildInputs = { freebsd.hostTool("m4") },
})
