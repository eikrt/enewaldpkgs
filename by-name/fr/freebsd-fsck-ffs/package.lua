local freebsd = require("freebsd")

return freebsd.component("sbin/fsck_ffs", {
  pname = "freebsd-fsck-ffs",
  freebsd = {
    extraPaths = { "sys/ufs/ffs" },
    aliases = { "fsck_ufs", "fsck_4.2bsd" },
  },
  buildInputs = { freebsd.library("libufs"), freebsd.library("libutil") },
  makeFlags = { "LIBUFS=", "LIBUTIL=" },
  meta = {
    description = "Check and repair a FreeBSD UFS filesystem",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "fsck_ffs",
  },
}, "8")
