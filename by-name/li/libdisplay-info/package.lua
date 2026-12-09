local version = "0.4.0"

return std.package {
  pname = "libdisplay-info",
  version = version,
  src = std.fetchFromGitLab {
    domain = "gitlab.freedesktop.org",
    owner = "emersion",
    repo = "libdisplay-info",
    tag = version,
    hash = "sha256-5wd7UUYfhlvhAGfWWa/O14Did7pEmhwSMeXiYoYx1vU=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { std.hostTool("pkg-config"), std.hostTool("python3"), enewald.hwdata },
  postPatch = [[
patchShebangs tool/gen-search-table.py
]],
  meta = {
    description = "EDID and DisplayID library",
    homepage = "https://gitlab.freedesktop.org/emersion/libdisplay-info",
    -- MIT, plus the PNP vendor table generated from hwdata's pnp.ids, which
    -- hwdata offers under either of two licenses
    license = { "MIT", "GPL-2.0-or-later OR XFree86-1.0" },
    mainProgram = "di-edid-decode",
  },
}
