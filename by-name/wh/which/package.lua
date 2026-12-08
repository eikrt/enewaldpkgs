local version = "2.25"

return std.package {
  pname = "which",
  version = version,
  src = std.fetchurl {
    url = "mirror://gnu/which/which-" .. version .. ".tar.gz",
    hash = "sha256-HLg+T3AuYLghGrXsTCr7qxsd7IAglFan0vr3WE7SJeo=",
  },
  buildSystem = "autotools",
  patches = { std.path("gcc15.patch") },
  enableParallelBuilding = true,
  meta = {
    description = "Shows the full path of (shell) commands",
    homepage = "https://www.gnu.org/software/which/",
    license = "GPL-3.0-or-later",
    mainProgram = "which",
  },
}
