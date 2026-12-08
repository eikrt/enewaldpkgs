local freebsd = require("freebsd")

return freebsd.component("sbin/mount_cd9660", {
  pname = "freebsd-mount-cd9660",
  buildInputs = { freebsd.library("libkiconv"), freebsd.library("libutil") },
  makeFlags = { "LIBKICONV=", "LIBUTIL=" },
  meta = {
    description = "Mount ISO 9660 filesystems on FreeBSD",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "mount_cd9660",
  },
}, "8")
