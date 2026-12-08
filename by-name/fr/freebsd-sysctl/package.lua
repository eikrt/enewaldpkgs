local freebsd = require("freebsd")

return freebsd.component("sbin/sysctl", {
  pname = "freebsd-sysctl",
  buildInputs = { freebsd.library("libjail") },
  makeFlags = { "LIBJAIL=" },
  meta = {
    description = "Read and modify FreeBSD kernel parameters",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "sysctl",
  },
}, "8")
