local freebsd = require("freebsd")

local version = "0.6.0"

return std.package {
  pname = "libudev-devd",
  version = version,
  src = std.fetchFromGitHub {
    owner = "wulf7",
    repo = "libudev-devd",
    rev = "v" .. version,
    hash = "sha256-CrRPJMJRYiYyEIy5XPFk286S87/paf6OfGkEdRPv28I=",
  },
  buildSystem = "meson",
  nativeBuildInputs = { std.hostTool("pkg-config") },
  buildInputs = { freebsd.library("libdevinfo"), nixpkgs["evdev-proto"] },
  -- Off by default and kept off: `enable-gpl` adds utils-gpl.c, LGPL code
  -- from systemd/GLib. Without it the library is BSD-2-Clause only.
  mesonFlags = { "-Denable-gpl=false" },
  meta = {
    description = "libudev-compatible interface for devd (FreeBSD)",
    homepage = "https://github.com/wulf7/libudev-devd",
    license = "BSD-2-Clause",
  },
}
