local version = "0.12.0"

return std.package {
  pname = "yyjson",
  version = version,
  src = std.fetchFromGitHub {
    owner = "ibireme",
    repo = "yyjson",
    tag = version,
    hash = "sha256-1CYnEgUMUc7eqdkv6M/KyL/MdVQBMov9HgLCycF6++w=",
  },
  buildSystem = "cmake",
  patches = {
    std.fetchpatch {
      url = "https://github.com/ibireme/yyjson/commit/bef00cb5fe1929944cc13dec13f0f23fa4ad568b.patch",
      hash = "sha256-oRFN95sgLqiwCzxvC3G4CFsD6sJtI5NeBWp4/WeaKCc=",
    },
  },
  cmakeFlags = { "-DBUILD_SHARED_LIBS=ON" },
  meta = {
    description = "Fastest JSON library in C",
    homepage = "https://github.com/ibireme/yyjson",
    license = "MIT",
  },
}
