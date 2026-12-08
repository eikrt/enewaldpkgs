local freebsd = require("freebsd")

return freebsd.component("sbin/newfs", {
  pname = "freebsd-newfs",
  freebsd = { extraPaths = { "sys/geom" } },
  buildInputs = { freebsd.library("libufs"), freebsd.library("libutil") },
  makeFlags = { "LIBUFS=", "LIBUTIL=" },
  meta = {
    description = "Create a FreeBSD UFS filesystem",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "newfs",
  },
}, "8")
