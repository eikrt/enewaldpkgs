local freebsd = require("freebsd")

return freebsd.component("sbin/umount", {
  pname = "freebsd-umount",
  freebsd = { extraPaths = { "sbin/mount", "usr.sbin/rpc.umntall" } },
  meta = {
    description = "Unmount FreeBSD filesystems",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "umount",
  },
}, "8")
