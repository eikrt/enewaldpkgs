local version = "1.26.0"

return function(platform)
  local build_inputs = { nixpkgs.libffi }
  if platform.os ~= "linux" then
    build_inputs[#build_inputs + 1] = enewald["epoll-shim"]
  end

  return std.package {
    pname = "wayland",
    version = version,
    src = std.fetchurl {
      url = "https://gitlab.freedesktop.org/wayland/wayland/-/releases/" .. version .. "/downloads/wayland-" .. version .. ".tar.xz",
      hash = "sha256-ZBduqkbklpkD4ob45e+DMa/8F/3wOsm1g4HSsjFit6M=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
    buildInputs = build_inputs,
    mesonFlags = {
      "-Dlibraries=true",
      "-Dscanner=false", -- enewald["wayland-scanner"]
      "-Dtests=false",
      "-Ddocumentation=false",
    },
    meta = {
      description = "Core Wayland window system code and protocol",
      homepage = "https://wayland.freedesktop.org/",
      license = "MIT",
    },
  }
end
