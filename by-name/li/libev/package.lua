local version = "4.33"

return std.package {
  pname = "libev",
  version = version,
  src = std.fetchurl {
    url = "https://dist.schmorp.de/libev/Attic/libev-" .. version .. ".tar.gz",
    hash = "sha256-UH63uNEBX77FuTXzTr7RW/NGvtBKEauCuO7oSMQgWuo=",
  },
  buildSystem = "autotools",
  patches = {
    std.fetchpatch {
      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/21a6f0f5829384117dfc1ed11ad67954562ef7d6/devel/libev/files/patch-ev.c",
      hash = "sha256-jaeJuCYM/U2ZNbbyA/7YOKvo0lj7Dc9L3LNJfZwcaw0=",
      extraPrefix = "",
    },
  },
  nativeBuildInputs = { nixpkgs.updateAutotoolsGnuConfigScriptsHook },
  meta = {
    description = "High-performance event loop/event model with lots of features",
    homepage = "https://software.schmorp.de/pkg/libev.html",
    license = "BSD-2-Clause",
  },
}
