local freebsd = require("freebsd")

return freebsd.component("sbin/mount", {
  pname = "freebsd-mount",
  buildInputs = { freebsd.library("libutil"), freebsd.library("libxo") },
  makeFlags = { "LIBUTIL=", "LIBXO=" },
  meta = {
    description = "Mount FreeBSD filesystems",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "mount",
  },
}, "8")
