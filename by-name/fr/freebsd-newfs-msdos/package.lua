local freebsd = require("freebsd")

return freebsd.component("sbin/newfs_msdos", {
  pname = "freebsd-newfs-msdos",
  meta = {
    description = "Create a FAT filesystem on FreeBSD",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "newfs_msdos",
  },
}, "8")
