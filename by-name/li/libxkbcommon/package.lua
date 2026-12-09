local version = "1.13.2"

return std.package {
  pname = "libxkbcommon",
  version = version,
  src = std.fetchFromGitHub {
    owner = "xkbcommon",
    repo = "libxkbcommon",
    tag = "xkbcommon-" .. version,
    hash = "sha256-JdS4+HPHDUUOUq5TUX2F5DicHif8wD3cPvMocWhD4S4=",
  },
  buildSystem = "meson",
  nativeBuildInputs = { std.hostTool("pkg-config"), std.hostTool("bison") },
  -- the keymap data (xkeyboard-config's many licenses are tracked by nixpkgs)
  -- and libxml2 for xkbregistry
  buildInputs = { nixpkgs.xkeyboard_config, enewald.libxml2 },
  mesonFlags = {
    "-Dxkb-config-extra-path=/etc/xkb",
    "-Denable-tools=false",
    "-Denable-x11=false",
    "-Denable-wayland=false",
    "-Denable-docs=false",
    "-Denable-xkbregistry=true",
    "-Denable-bash-completion=false",
  },
  preConfigure = [[
for p in $buildInputs; do
  if [ -d "$p/share/X11/xkb" ]; then
    mesonFlagsArray+=("-Dxkb-config-root=$p/share/X11/xkb")
  fi
done
]],
  meta = {
    description = "Library to handle keyboard descriptions",
    homepage = "https://xkbcommon.org",
    -- per the SPDX tags of the files compiled into the libraries (see the
    -- source's LICENSE); test data is not installed
    license = {
      "MIT", "MIT-open-group", "HPND", "HPND-sell-variant", "ISC",
      "LicenseRef-digital-equipment-corporation",
    },
  },
}
