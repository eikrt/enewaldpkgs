local version = "2.4.134"

return function(platform)
  local linux = platform.os == "linux"
  local function feature(name, on) return "-D" .. name .. "=" .. (on and "enabled" or "disabled") end
  return std.package {
    pname = "libdrm",
    version = version,
    src = std.fetchurl {
      url = "https://dri.freedesktop.org/libdrm/libdrm-" .. version .. ".tar.xz",
      hash = "sha256-rF500VeDDri+5Exqa/OtSXdO8N0qcr2tdKjyAwi1KpU=",
    },
    buildSystem = "meson",
    nativeBuildInputs = { std.hostTool("pkg-config") },
    mesonFlags = {
      -- the GPUs FreeBSD's drm-kmod drives (amdgpu, radeon), and no
      -- Intel (needs libpciaccess)
      feature("amdgpu", true),
      feature("radeon", true),
      feature("intel", false),
      feature("nouveau", false),
      feature("vmwgfx", false),
      feature("omap", false),
      feature("exynos", false),
      feature("freedreno", false),
      feature("tegra", false),
      feature("vc4", linux),
      -- its kernel header is GPL-2.0 WITH Linux-syscall-note
      feature("etnaviv", false),
      feature("cairo-tests", false),
      feature("man-pages", false),
      feature("valgrind", false),
      "-Dtests=false",
      "-Dinstall-test-programs=false",
    },
    meta = {
      description = "Direct Rendering Manager library and headers",
      homepage = "https://gitlab.freedesktop.org/mesa/drm",
      license = "MIT",
    },
  }
end
