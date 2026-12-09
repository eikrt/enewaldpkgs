local version = "0.2.0"

return std.package {
  pname = "wmenu",
  version = version,
  src = std.fetchFromCodeberg {
    owner = "adnano",
    repo = "wmenu",
    tag = version,
    hash = "sha256-JkKA3MUfRLsZWgvDyiYdqb8u4nGSfboL6Ecy7poPW1k=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
  buildInputs = {
    enewald.wayland, enewald["wayland-protocols"], enewald.libxkbcommon, nixpkgs.cairo, nixpkgs.pango,
  },
  meta = {
    description = "Efficient dynamic menu for Sway and wlroots based Wayland compositors",
    homepage = "https://codeberg.org/adnano/wmenu",
    -- dmenu's MIT/X Consortium License
    license = "MIT",
    mainProgram = "wmenu",
  },
}
