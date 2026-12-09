-- Without gdk-pixbuf: solid colours and PNG images (through cairo).
local version = "1.2.2"

return function(platform)
  return std.package {
    pname = "swaybg",
    version = version,
    src = std.fetchFromGitHub {
      owner = "swaywm",
      repo = "swaybg",
      tag = "v" .. version,
      hash = "sha256-ByocNDqkv1ufN3Rr5yrfGkN5zS+Cw1e8QLQ+5opc1K4=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
    buildInputs = { enewald.wayland, enewald["wayland-protocols"], nixpkgs.cairo },
    mesonFlags = { "-Dgdk-pixbuf=disabled", "-Dman-pages=disabled" },
    hardeningDisable = platform.os == "freebsd" and { "fortify" } or {},
    meta = {
      description = "Wallpaper tool for Wayland compositors",
      homepage = "https://github.com/swaywm/swaybg",
      license = "MIT",
      mainProgram = "swaybg",
    },
  }
end
