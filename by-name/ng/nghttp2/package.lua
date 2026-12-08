local version = "1.70.0"

return std.package {
  pname = "nghttp2",
  version = version,
  src = std.fetchurl {
    url = "https://github.com/nghttp2/nghttp2/releases/download/v" .. version .. "/nghttp2-" .. version .. ".tar.bz2",
    hash = "sha256-j6yh94qpmsO8F2ina34PazbY5qYsE4GHUbHSBfAvlAU=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = { nixpkgs["pkg-config"] },
  buildInputs = {
    enewald["c-ares"],
    enewald.libev,
    enewald.zlib,
    enewald.openssl,
  },
  postPatch = [[
substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
]],
  configureFlags = {
    "--disable-examples",
    "--enable-app",
    "--disable-http3",
  },
  enableParallelBuilding = true,
  doCheck = false,
  meta = {
    description = "HTTP/2 C library and tools",
    homepage = "https://nghttp2.org/",
    license = "MIT",
  },
}
