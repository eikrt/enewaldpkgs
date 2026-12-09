-- PNG and PPM only (no libjpeg).
local version = "1.5.0"

return std.package {
  pname = "grim",
  version = version,
  src = std.fetchFromGitLab {
    domain = "gitlab.freedesktop.org",
    owner = "emersion",
    repo = "grim",
    rev = "v" .. version,
    hash = "sha256-oPo6zrS3gCnviIK0+gPvtal+6c7fNFWtXnAA0YfaS+U=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
  buildInputs = { enewald.pixman, enewald.wayland, enewald["wayland-protocols"], nixpkgs.libpng },
  mesonFlags = { "-Djpeg=disabled", "-Dman-pages=disabled", "-Dwerror=false" },
  meta = {
    description = "Grab images from a Wayland compositor",
    homepage = "https://gitlab.freedesktop.org/emersion/grim",
    license = "MIT",
    mainProgram = "grim",
  },
}
