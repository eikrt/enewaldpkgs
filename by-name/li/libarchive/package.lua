local version = "3.8.9"

-- Single output for now: named outputs (lib, dev) are not supported by
-- std.package yet, so headers and libraries live next to the tools.
return std.package {
  pname = "libarchive",
  version = version,
  src = std.fetchFromGitHub {
    owner = "libarchive",
    repo = "libarchive",
    rev = "v" .. version,
    hash = "sha256-/CoInUlOiFvR83mEeV3Tx+2SQGywWDQ4nY+NstE/cP4=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = { std.hostTool("autoreconfHook"), std.hostTool("pkg-config") },
  buildInputs = {
    enewald.bzip2, enewald.lzo, enewald.openssl, enewald.xz,
    enewald.zlib, enewald.zstd, enewald.libxml2,
  },
  postPatch = [[
substituteInPlace Makefile.am --replace-fail '/bin/pwd' "$(type -P pwd)"
]],
  meta = {
    description = "Multi-format archive and compression library",
    homepage = "http://libarchive.org",
    license = "BSD-3-Clause",
  },
}
