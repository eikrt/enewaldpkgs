-- foot with its terminfo in $out/share/terminfo; foot points TERMINFO there
-- for its children, so TERM=foot works without a system terminfo entry.
local freebsd = require("freebsd")

local version = "1.28.0"

return function(platform)
  local build_inputs = {
    enewald.tllist, enewald.fcft, enewald.pixman, enewald.wayland, enewald["wayland-protocols"],
    enewald.libxkbcommon, nixpkgs.fontconfig,
  }
  if platform.os ~= "linux" then build_inputs[#build_inputs + 1] = enewald["epoll-shim"] end
  if platform.os == "freebsd" then
    -- <threads.h> (C11 threads) is libstdthreads' on FreeBSD
    build_inputs[#build_inputs + 1] = freebsd.library("libstdthreads")
    build_inputs[#build_inputs + 1] = nixpkgs["evdev-proto"] -- linux/input-event-codes.h
  end

  return std.package {
    pname = "foot",
    version = version,
    src = std.fetchFromCodeberg {
      owner = "dnkl",
      repo = "foot",
      tag = version,
      hash = "sha256-CZlbQut5jM8/dWuLlJPDaLBykV7K5l/caB3DLQ94mG8=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = {
      std.hostTool("pkg-config"), std.hostTool("python3"), std.hostTool("ncurses"),
      enewald["wayland-scanner"],
    },
    buildInputs = build_inputs,
    mesonFlags = {
      "-Dterminfo=enabled",
      "-Ddefault-terminfo=foot",
      "-Ddocs=disabled",
      -- the themes are other people's colour schemes, not needed here
      "-Dthemes=false",
      "-Dime=true",
      "-Dgrapheme-clustering=disabled",
      "-Dtests=false",
      "-Dutmp-backend=none",
      "-Dwerror=false",
    },
    preConfigure = [[
mesonFlagsArray+=("-Dcustom-terminfo-install-location=$out/share/terminfo")
]],
    meta = {
      description = "Fast, lightweight and minimalistic Wayland terminal emulator",
      homepage = "https://codeberg.org/dnkl/foot",
      -- MIT, plus a table generated from Unicode's emoji-variation-sequences.txt
      license = { "MIT", "Unicode-3.0" },
      mainProgram = "foot",
    },
  }
end
