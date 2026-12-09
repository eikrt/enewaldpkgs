local version = "1.31.3"

return function(platform)
  local freebsd = platform.os == "freebsd"
  local build_inputs = { enewald.libevdev, enewald.mtdev }
  if freebsd then build_inputs[#build_inputs + 1] = enewald["epoll-shim"] end

  return std.package {
    pname = "libinput",
    version = version,
    src = std.fetchFromGitLab {
      domain = "gitlab.freedesktop.org",
      owner = "libinput",
      repo = "libinput",
      rev = version,
      hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=",
    },
    buildSystem = "meson",
    nativeBuildInputs = { std.hostTool("pkg-config") },
    buildInputs = build_inputs,
    propagatedBuildInputs = { freebsd and enewald["libudev-devd"] or enewald["libudev-zero"] },
    mesonFlags = {
      "--sysconfdir=/etc",
      "-Dlibwacom=false",
      "-Dmtdev=true",
      "-Ddebug-gui=false",
      "-Dtests=false",
      "-Dinstall-tests=false",
      "-Ddocumentation=false",
      "-Dlua-plugins=disabled",
    },
    -- /etc/libinput belongs to the system, not the package
    postPatch = [[
sed -i "/install_emptydir(dir_etc \/ 'libinput')/d" meson.build
]],
    preConfigure = [[
for p in $buildInputs; do
  if [ -d "$p/include/libepoll-shim" ]; then
    mesonFlagsArray+=("-Depoll-dir=$p")
  fi
done
]],
    meta = {
      description = "Input device handling for Wayland compositors",
      homepage = "https://www.freedesktop.org/wiki/Software/libinput/",
      -- the bundled kernel input headers are GPL-2.0 WITH Linux-syscall-note,
      -- which leaves programs using them alone
      license = "MIT",
      mainProgram = "libinput",
    },
  }
end
