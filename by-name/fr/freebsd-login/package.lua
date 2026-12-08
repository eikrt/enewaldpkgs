local freebsd = require("freebsd")

return freebsd.component("usr.bin/login", {
  pname = "freebsd-login",
  buildInputs = { freebsd.library("libutil"), freebsd.library("libpam"), freebsd.library("libbsm") },
  makeFlags = { "LIBUTIL=", "LIBPAM=", "LIBBSM=", "MK_SETUID_LOGIN=no" },
  postInstall = [[
for file in fbtab login.conf motd.template login.access; do
  install -Dm644 "$src/usr.bin/login/$file" "$out/etc/$file"
done
]],
  meta = {
    description = "Start an authenticated FreeBSD login session",
    homepage = "https://www.freebsd.org/",
    license = "BSD-3-Clause",
    mainProgram = "login",
  },
}, "1")
