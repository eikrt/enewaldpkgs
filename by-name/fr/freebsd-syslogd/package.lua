local freebsd = require("freebsd")

return freebsd.component("usr.sbin/syslogd", {
  pname = "freebsd-syslogd",
  freebsd = {
    extraPaths = { "usr.bin/wall" },
  },
  buildInputs = {
    freebsd.library("libutil"),
    freebsd.library("libcasper"),
    freebsd.library("libcapsicum"),
    freebsd.library("libnv"),
  },
  makeFlags = { "LIBUTIL=", "LIBCASPER=", "LIBCAP_NET=", "LIBNV=" },
  meta = {
    description = "FreeBSD system logging daemon",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "syslogd",
  },
}, "8")
