local version = "4.3.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local ld_var = platform.os == "darwin" and "DYLD_LIBRARY_PATH" or "LD_LIBRARY_PATH"

  return std.package {
    pname = "libressl",
    version = version,
    src = std.fetchurl {
      url = "mirror://openbsd/LibreSSL/libressl-" .. version .. ".tar.gz",
      hash = "sha256-7fAa7iTGXWnmqe/LnUS82mgv+dTzu72V55Th36kIR7U=",
    },
    buildSystem = "cmake",
    patches = {
      std.path("tls-default-ca-file.patch"),
    },
    postPatch = [[
patchShebangs tests/
]],
    preConfigure = [[
rm -f configure
]],
    cmakeFlags = {
      "-DENABLE_NC=ON",
      "-DCMAKE_C_FLAGS=-DHAVE_GNU_STACK",
      "-DTLS_DEFAULT_CA_FILE=/etc/ssl/certs/ca-certificates.crt",
      "-DBUILD_SHARED_LIBS=ON",
    },
    doCheck = not is_cross,
    preCheck = string.format([[
export PREVIOUS_%s="${%s:-}"
export %s="${%s:-}:$(realpath tls/):$(realpath ssl/):$(realpath crypto/)"
]], ld_var, ld_var, ld_var, ld_var),
    postCheck = string.format([[
export %s="$PREVIOUS_%s"
]], ld_var, ld_var),
    meta = {
      description = "Free TLS/SSL implementation",
      homepage = "https://www.libressl.org",
      license = "OpenSSL",
      mainProgram = "openssl",
    },
  }
end
