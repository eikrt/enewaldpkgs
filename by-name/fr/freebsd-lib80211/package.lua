local freebsd = require("freebsd")

return freebsd.component("lib/lib80211", {
  pname = "freebsd-lib80211",
  buildInputs = { enewald["freebsd-libsbuf"], enewald["freebsd-libbsdxml"] },
  installTargets = { "install", "installconfig" },
})
