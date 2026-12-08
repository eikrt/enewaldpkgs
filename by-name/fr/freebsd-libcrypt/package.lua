local freebsd = require("freebsd")

return freebsd.component("lib/libcrypt", {
  pname = "freebsd-libcrypt",
  freebsd = {
    extraPaths = { "sys/kern", "sys/crypto", "lib/libmd", "secure/lib/libcrypt" },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  buildInputs = { enewald["freebsd-libmd"] },
})
