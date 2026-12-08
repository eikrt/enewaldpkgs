local freebsd = require("freebsd")

return freebsd.component("sbin/ping", {
  pname = "freebsd-ping",
  freebsd = {
    aliases = { "ping6" },
  },
  buildInputs = {
    freebsd.library("msun"),
    freebsd.library("libmd"),
    freebsd.library("libcasper"),
    freebsd.library("libcapsicum"),
    freebsd.library("libipsec"),
  },
  makeFlags = { "LIBM=", "LIBMD=", "LIBCASPER=", "LIBCAP_DNS=", "LIBIPSEC=" },
  meta = {
    description = "Send ICMP echo requests over IPv4 and IPv6",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "ping",
  },
}, "8")
