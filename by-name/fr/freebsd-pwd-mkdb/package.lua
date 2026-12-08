local freebsd = require("freebsd")

return freebsd.component("usr.sbin/pwd_mkdb", {
  pname = "freebsd-pwd-mkdb",
  freebsd = { extraPaths = { "lib/libc/gen" } },
  meta = {
    description = "Generate the FreeBSD password databases",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "pwd_mkdb",
  },
}, "8")
