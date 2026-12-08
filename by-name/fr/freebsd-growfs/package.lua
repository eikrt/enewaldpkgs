local freebsd = require("freebsd")

return freebsd.component("sbin/growfs", {
  pname = "freebsd-growfs",
  buildInputs = { freebsd.library("libufs"), freebsd.library("libutil") },
  makeFlags = { "LIBUFS=", "LIBUTIL=" },
  meta = {
    description = "Grow a FreeBSD UFS filesystem",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "growfs",
  },
}, "8")
