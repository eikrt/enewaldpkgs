local freebsd = require("freebsd")

return freebsd.component("lib/libmd", {
  pname = "freebsd-libmd",
  freebsd = {
    extraPaths = { "sys/crypto", "sys/sys", "sys/kern", "lib/libc/Versions.def" },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  preBuild = [[
mkdir -p "$BSDSRCDIR/lib/libmd/sys"
]],
})
