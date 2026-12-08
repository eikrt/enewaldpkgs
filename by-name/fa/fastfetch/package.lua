local freebsd = require("freebsd")

local version = "2.69.0"

return function(platform)
  local build_inputs = { enewald.yyjson, enewald.zlib }
  local patches = {}
  if platform.os == "darwin" then
    build_inputs[#build_inputs + 1] = nixpkgs["apple-sdk_15"]
  elseif platform.os == "freebsd" then
    build_inputs[#build_inputs + 1] = freebsd.library("libgeom")
    build_inputs[#build_inputs + 1] = freebsd.library("libbsdxml")
    build_inputs[#build_inputs + 1] = freebsd.library("libsbuf")
    build_inputs[#build_inputs + 1] = freebsd.library("libusbhid")
    patches = { std.path("freebsd-no-libbluetooth.patch") }
  end

  return std.package {
    pname = "fastfetch",
    version = version,
    src = std.fetchFromGitHub {
      owner = "fastfetch-cli",
      repo = "fastfetch",
      tag = version,
      hash = "sha256-osfQZEP6t3TdwlO+0agD8fU2z1UECJWLF+WPovwEk64=",
    },
    buildSystem = "cmake",
    patches = patches,
    nativeBuildInputs = { nixpkgs["pkg-config"], nixpkgs.python3 },
    buildInputs = build_inputs,
    cmakeFlags = {
      "-DENABLE_SYSTEM_YYJSON=ON",
      "-DENABLE_DIRECTX_HEADERS=OFF",
      "-DENABLE_IMAGEMAGICK6=OFF",
      "-DENABLE_IMAGEMAGICK7=OFF",
      "-DENABLE_CHAFA=OFF",
      "-DENABLE_VULKAN=OFF",
      "-DENABLE_WAYLAND=OFF",
      "-DENABLE_XCB_RANDR=OFF",
      "-DENABLE_XRANDR=OFF",
      "-DENABLE_GLX=OFF",
      "-DENABLE_OSMESA=OFF",
      "-DENABLE_OPENCL=OFF",
      "-DENABLE_PULSE=OFF",
      "-DENABLE_DDCUTIL=OFF",
      "-DENABLE_DBUS=OFF",
      "-DENABLE_GIO=OFF",
      "-DENABLE_DCONF=OFF",
      "-DENABLE_XFCONF=OFF",
      "-DENABLE_SQLITE3=OFF",
      "-DENABLE_RPM=OFF",
      "-DENABLE_EGL=OFF",
      "-DENABLE_DRM=OFF",
      "-DENABLE_DRM_AMDGPU=OFF",
      "-DENABLE_ELF=OFF",
      "-DENABLE_ZFS=OFF",
      "-DENABLE_LIBZFS=OFF",
    },
    preConfigure = [[
cmakeFlagsArray+=("-DCMAKE_INSTALL_SYSCONFDIR=$out/etc")
]],
    meta = {
      description = "Fast and highly customizable system information tool",
      homepage = "https://github.com/fastfetch-cli/fastfetch",
      license = "MIT",
      mainProgram = "fastfetch",
    },
  }
end
