-- VNC server for wlroots compositors (headless sessions included). No PAM
-- and no TLS: keep it on a host-only port, or behind ssh.
local version = "0.10.2"

return function(platform)
  local build_inputs = {
    enewald.aml, enewald.neatvnc, enewald.pixman, enewald.libdrm, enewald.libxkbcommon,
    enewald.wayland, nixpkgs.jansson,
  }
  if platform.os == "freebsd" then
    build_inputs[#build_inputs + 1] = nixpkgs["evdev-proto"] -- linux/input-event-codes.h
  end

  return std.package {
    pname = "wayvnc",
    version = version,
    src = std.fetchFromGitHub {
      owner = "any1",
      repo = "wayvnc",
      rev = "v" .. version,
      hash = "sha256-mx5PjNsRfgF2jm+VEHcJsHl2h1UzXtcucO8o/OnROMk=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
    buildInputs = build_inputs,
    mesonFlags = {
      "-Dscreencopy-dmabuf=disabled",
      "-Dpam=disabled",
      "-Dman-pages=disabled",
      "-Dtests=false",
    },
    meta = {
      description = "VNC server for wlroots based Wayland compositors",
      homepage = "https://github.com/any1/wayvnc",
      -- ISC; its bundled include/sys/queue.h (compiled in) is BSD-3-Clause
      license = { "ISC", "BSD-3-Clause" },
      mainProgram = "wayvnc",
    },
  }
end
