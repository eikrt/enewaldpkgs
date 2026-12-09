local freebsd = require("freebsd")

-- C11 threads (<threads.h>, libstdthreads): a separate library on FreeBSD,
-- not part of libc. foot, fcft and neatvnc include <threads.h>.
return freebsd.component("lib/libstdthreads", {
  pname = "freebsd-libstdthreads",
  freebsd = {
    extraPaths = { "lib/libc/Versions.def" },
  },
})
