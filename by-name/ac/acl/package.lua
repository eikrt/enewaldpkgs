local version = "2.4.0"

return std.package {
  pname = "acl",
  version = version,
  src = std.fetchurl {
    url = "mirror://savannah/acl/acl-" .. version .. ".tar.gz",
    hash = "sha256-c8hTw9ROH2k+WpaphvG9GdPQ2sLH1FPnlhd3dLxOX2o=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = { nixpkgs.gettext },
  buildInputs = { enewald.attr },
  enableParallelBuilding = true,
  postPatch = [[
patchShebangs .
]],
  meta = {
    description = "Library and tools for manipulating access control lists",
    homepage = "https://savannah.nongnu.org/projects/acl",
    license = "GPL-2.0-or-later",
  },
}
