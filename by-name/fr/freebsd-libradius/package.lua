local freebsd = require("freebsd")

return freebsd.component("lib/libradius", {
  pname = "freebsd-libradius",
  buildInputs = { enewald.openssl },
})
