local freebsd = require("freebsd")

return freebsd.component("usr.bin/su", {
  pname = "freebsd-su",
  buildInputs = { freebsd.library("libutil"), freebsd.library("libpam"), freebsd.library("libbsm") },
  makeFlags = { "LIBUTIL=", "LIBPAM=", "LIBBSM=" },
  meta = {
    description = "Start a shell or command as another FreeBSD user",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "su",
  },
}, "1")
