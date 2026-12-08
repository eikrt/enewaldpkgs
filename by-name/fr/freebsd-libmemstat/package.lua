local freebsd = require("freebsd")

return freebsd.component("lib/libmemstat", {
  pname = "freebsd-libmemstat",
  freebsd = {
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  buildInputs = { enewald["freebsd-libkvm"] },
})
