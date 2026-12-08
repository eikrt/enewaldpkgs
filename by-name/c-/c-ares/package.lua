local version = "1.34.8"

return std.package {
  pname = "c-ares",
  version = version,
  src = std.fetchurl {
    url = "https://github.com/c-ares/c-ares/releases/download/v" .. version .. "/c-ares-" .. version .. ".tar.gz",
    hash = "sha256-wiK21oEJb5RE0sSGPSwRdAGeJ8rMoKSlwRTTbdfXv3g=",
  },
  buildSystem = "cmake",
  nativeBuildInputs = { nixpkgs.updateAutotoolsGnuConfigScriptsHook },
  enableParallelBuilding = true,
  preFixup = [[
substituteInPlace $out/lib/pkgconfig/libcares.pc --replace-fail '${prefix}/' ""
]],
  meta = {
    description = "C library for asynchronous DNS requests",
    homepage = "https://c-ares.haxx.se",
    license = "MIT",
  },
}
