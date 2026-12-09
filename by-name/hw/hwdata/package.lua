local version = "0.411"

return std.package {
  pname = "hwdata",
  version = version,
  src = std.fetchFromGitHub {
    owner = "vcrhonek",
    repo = "hwdata",
    tag = "v" .. version,
    hash = "sha256-Y2iBWSOYPCliGsy1rMBBsCT9imzGpgEWJgJHebN/jUA=",
  },
  buildSystem = "autotools",
  doCheck = false,
  meta = {
    description = "Hardware Database, including Monitors, pci.ids, usb.ids, and video cards",
    homepage = "https://github.com/vcrhonek/hwdata",
    -- the repository's LICENSE: all of its data under GPL-2.0-or-later or
    -- XFree86-1.0, either one (pci.ids' own header also offers BSD-3-Clause)
    license = "GPL-2.0-or-later OR XFree86-1.0",
  },
}
