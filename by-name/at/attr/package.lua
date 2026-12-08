local version = "2.6.0"

return std.package {
  pname = "attr",
  version = version,
  src = std.fetchurl {
    url = "mirror://savannah/attr/attr-" .. version .. ".tar.gz",
    hash = "sha256-1C+jdFExgLtIyxGkZpb0iCQOUST/HmrYiwq/9waYVhI=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = { nixpkgs.gettext },
  postPatch = [[
for script in install-sh include/install-sh; do
  [ -e "$script" ] && patchShebangs "$script"
done
]],
  doCheck = false,
  meta = {
    description = "Library and tools for manipulating extended attributes",
    homepage = "https://savannah.nongnu.org/projects/attr/",
    license = "GPL-2.0-or-later",
  },
}
