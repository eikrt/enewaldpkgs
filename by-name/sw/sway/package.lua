-- Sway on the GPU-less wlroots: no tray (sd-bus), Xwayland or gdk-pixbuf,
-- and no default wallpaper. Its default config is $out/etc/sway/config.
local version = "1.12"

return function(platform)
  local build_inputs = {
    enewald.wlroots, enewald.wayland, enewald["wayland-protocols"], enewald.libxkbcommon,
    enewald.pixman, enewald.libdrm, enewald.libinput, enewald.libevdev,
    enewald["json-c"], enewald.pcre2, nixpkgs.cairo, nixpkgs.pango,
  }
  if platform.os == "freebsd" then
    build_inputs[#build_inputs + 1] = enewald["libudev-devd"]
    build_inputs[#build_inputs + 1] = nixpkgs["evdev-proto"] -- linux/input-event-codes.h
  else
    build_inputs[#build_inputs + 1] = enewald["libudev-zero"]
  end

  return std.package {
    pname = "sway",
    version = version,
    src = std.fetchFromGitHub {
      owner = "swaywm",
      repo = "sway",
      rev = version,
      hash = "sha256-OcF7jOOHhFPhM5APn5riy8S5jsEr9jALCVh9nBtD7Nk=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), enewald["wayland-scanner"] },
    buildInputs = build_inputs,
    mesonFlags = {
      "-Ddefault-wallpaper=false",
      "-Dzsh-completions=false",
      "-Dbash-completions=false",
      "-Dfish-completions=false",
      "-Dswaybar=true",
      "-Dswaynag=true",
      "-Dtray=disabled",
      "-Dgdk-pixbuf=disabled",
      "-Dman-pages=disabled",
    },
    meta = {
      description = "i3-compatible tiling Wayland compositor",
      homepage = "https://swaywm.org",
      license = "MIT",
      mainProgram = "sway",
    },
  }
end
