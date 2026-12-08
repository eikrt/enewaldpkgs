local freebsd = require("freebsd")

return freebsd.component("sbin/fsck", {
  pname = "freebsd-fsck",
  buildInputs = { freebsd.library("libutil") },
  makeFlags = { "LIBUTIL=" },
  meta = {
    description = "Run FreeBSD filesystem checkers",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "fsck",
  },
}, "8")
