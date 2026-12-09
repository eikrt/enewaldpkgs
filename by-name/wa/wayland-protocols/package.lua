local version = "1.49"

return std.package {
  pname = "wayland-protocols",
  version = version,
  src = std.fetchurl {
    url = "https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/" .. version .. "/downloads/wayland-protocols-" .. version .. ".tar.xz",
    hash = "sha256-7EyPdJQtbf96zotM5HZPDvn/YYqTXZdOp37e4q0kCxQ=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { enewald["wayland-scanner"] },
  mesonFlags = { "-Dtests=false" },
  meta = {
    description = "Wayland protocol extensions",
    homepage = "https://gitlab.freedesktop.org/wayland/wayland-protocols",
    license = "MIT",
  },
}
