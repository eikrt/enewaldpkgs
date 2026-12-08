local freebsd = require("freebsd")

return freebsd.component("lib/libkvm", {
  pname = "freebsd-libkvm",
  freebsd = {
    extraPaths = {
      "sys/amd64/include",
      "sys/arm/include",
      "sys/arm64/include",
      "sys/i386/include",
      "sys/powerpc/include",
      "sys/riscv/include",
    },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  buildInputs = { enewald["freebsd-libelf"] },
})
