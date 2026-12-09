-- wlroots without a GPU stack (no Mesa): the pixman renderer and the shm
-- and DRM dumb-buffer allocators. Backends: headless and Wayland (always
-- built), DRM (KMS on hardware drm-kmod drives) and libinput. No Xwayland.
local version = "0.20.2"

return function(platform)
  local build_inputs = {
    enewald.wayland, enewald["wayland-protocols"], enewald.libxkbcommon, enewald.pixman,
    enewald.libdrm, enewald.libinput, enewald.seatd, enewald["libdisplay-info"],
  }
  if platform.os == "freebsd" then
    build_inputs[#build_inputs + 1] = enewald["libudev-devd"]
    build_inputs[#build_inputs + 1] = nixpkgs["evdev-proto"] -- linux/input-event-codes.h
  else
    build_inputs[#build_inputs + 1] = enewald["libudev-zero"]
  end

  return std.package {
    pname = "wlroots",
    version = version,
    src = std.fetchFromGitLab {
      domain = "gitlab.freedesktop.org",
      owner = "wlroots",
      repo = "wlroots",
      rev = version,
      hash = "sha256-VdYymvzYp6/R255AK20j4xTd+JbCZgNiRfgeRJD+UZY=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"], enewald.hwdata },
    buildInputs = build_inputs,
    propagatedBuildInputs = { enewald.libinput },
    mesonFlags = {
      "-Dbackends=drm,libinput",
      "-Drenderers=[]",
      "-Dallocators=[]",
      "-Dsession=enabled",
      "-Dxwayland=disabled",
      "-Dxcb-errors=disabled",
      "-Dcolor-management=disabled",
      "-Dlibliftoff=disabled",
      "-Dexamples=false",
    },
    meta = {
      description = "Modular Wayland compositor library",
      homepage = "https://gitlab.freedesktop.org/wlroots/wlroots",
      -- MIT, plus the DRM backend's PNP vendor table generated from hwdata's
      -- pnp.ids, which hwdata offers under either of two licenses
      license = { "MIT", "GPL-2.0-or-later OR XFree86-1.0" },
    },
  }
end
