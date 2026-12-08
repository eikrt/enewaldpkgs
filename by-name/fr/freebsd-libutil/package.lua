local freebsd = require("freebsd")

return freebsd.component("lib/libutil", {
  pname = "freebsd-libutil",
  freebsd = {
    extraPaths = { "lib/libc/gen", "lib/libc/Versions.def" },
    outputs = { "out", "man", "debug" },
    noLibc = true,
  },
  postPatch = [[
if [ -n "${FREEBSD_PWD_MKDB:-}" ]; then
  substituteInPlace lib/libutil/pw_util.c --replace-fail _PATH_PWD_MKDB "\"$FREEBSD_PWD_MKDB/bin/pwd_mkdb\""
fi
]],
})
