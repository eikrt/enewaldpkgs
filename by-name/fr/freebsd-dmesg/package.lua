local freebsd = require("freebsd")

return freebsd.component("sbin/dmesg", {
  pname = "freebsd-dmesg",
  buildInputs = { freebsd.library("libkvm") },
  makeFlags = { "LIBKVM=" },
  meta = {
    description = "Display the FreeBSD kernel message buffer",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "dmesg",
  },
}, "8")
