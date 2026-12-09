-- wayland-scanner alone (a build tool: `nativeBuildInputs`), from wayland's
-- source with the libraries off. Without DTD validation it needs only expat.
local version = "1.26.0"

return std.package {
  pname = "wayland-scanner",
  version = version,
  src = std.fetchurl {
    url = "https://gitlab.freedesktop.org/wayland/wayland/-/releases/" .. version .. "/downloads/wayland-" .. version .. ".tar.xz",
    hash = "sha256-ZBduqkbklpkD4ob45e+DMa/8F/3wOsm1g4HSsjFit6M=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { std.hostTool("pkg-config") },
  buildInputs = { enewald.expat },
  mesonFlags = {
    "-Dlibraries=false",
    "-Dscanner=true",
    "-Dtests=false",
    "-Ddocumentation=false",
    "-Ddtd_validation=false",
  },
  meta = {
    description = "C code generator for Wayland protocol XML files",
    homepage = "https://wayland.freedesktop.org/",
    license = "MIT",
    mainProgram = "wayland-scanner",
  },
}
