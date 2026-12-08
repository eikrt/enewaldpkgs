local freebsd = require("freebsd")

return freebsd.component("lib/libifconfig", {
  pname = "freebsd-libifconfig",
  freebsd = {
    extraPaths = { "tools/lua", "lib/libc/Versions.def" },
  },
  buildInputs = { enewald["freebsd-msun"] },
  nativeBuildInputs = { freebsd.hostTool("lua") },
  makeFlags = { "STRIP=-s", "LUA=lua" },
})
