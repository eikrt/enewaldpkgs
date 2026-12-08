local freebsd = require("freebsd")

return freebsd.component("sbin/mount_msdosfs", {
  pname = "freebsd-mount-msdosfs",
  buildInputs = { freebsd.library("libkiconv"), freebsd.library("libutil") },
  makeFlags = { "LIBKICONV=", "LIBUTIL=" },
  meta = {
    description = "Mount FAT filesystems on FreeBSD",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "mount_msdosfs",
  },
}, "8")
