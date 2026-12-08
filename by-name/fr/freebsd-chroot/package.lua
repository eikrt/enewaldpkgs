local freebsd = require("freebsd")

return freebsd.component("usr.sbin/chroot", {
  pname = "freebsd-chroot",
  meta = {
    description = "Run a command with a different FreeBSD root directory",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "chroot",
  },
}, "8")
