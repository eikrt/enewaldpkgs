local freebsd = require("freebsd")

return freebsd.component("sbin/swapon", {
  pname = "freebsd-swapon",
  freebsd = { aliases = { "swapoff", "swapctl" } },
  buildInputs = { freebsd.library("libutil") },
  makeFlags = { "LIBUTIL=" },
  meta = {
    description = "Manage paging devices on FreeBSD",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "swapon",
  },
}, "8")
