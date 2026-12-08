local freebsd = require("freebsd")

return freebsd.component("usr.bin/netstat", {
  pname = "freebsd-netstat",
  buildInputs = {
    freebsd.library("libjail"),
    freebsd.library("libkvm"),
    freebsd.library("libmemstat"),
    freebsd.library("libnetgraph"),
    freebsd.library("libutil"),
    freebsd.library("libxo"),
  },
  makeFlags = { "LIBJAIL=", "LIBKVM=", "LIBMEMSTAT=", "LIBNETGRAPH=", "LIBUTIL=", "LIBXO=" },
  meta = {
    description = "Display FreeBSD network status and statistics",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "netstat",
  },
}, "1")
