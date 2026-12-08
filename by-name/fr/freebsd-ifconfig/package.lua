local freebsd = require("freebsd")

return freebsd.component("sbin/ifconfig", {
  pname = "freebsd-ifconfig",
  buildInputs = {
    freebsd.library("libifconfig"),
    freebsd.library("msun"),
    freebsd.library("lib80211"),
    freebsd.library("libjail"),
    freebsd.library("libnv"),
    freebsd.library("libutil"),
  },
  makeFlags = { "LIBIFCONFIG=", "LIBM=", "LIB80211=", "LIBJAIL=", "LIBNV=", "LIBUTIL=" },
  meta = {
    description = "Configure and inspect FreeBSD network interfaces",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "ifconfig",
  },
}, "8")
