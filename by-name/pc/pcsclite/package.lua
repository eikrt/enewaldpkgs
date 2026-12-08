local version = "2.4.1"

return function(platform)
  local udev_support = platform.os == "linux"
  local build_inputs = {}
  if udev_support then
    build_inputs[#build_inputs + 1] = enewald["libudev-zero"]
  else
    build_inputs[#build_inputs + 1] = enewald.libusb
  end

  local meson_flags = {
    "-Dsysconfdir=/etc",
    "-Dusbdropdir=/var/lib/pcsc/drivers",
    "-Dlibsystemd=false",
    "-Dpolkit=false",
    "-Dipcdir=/run/pcscd",
  }
  if not udev_support then
    meson_flags[#meson_flags + 1] = "-Dlibudev=false"
  end

  return std.package {
    pname = "pcsclite",
    version = version,
    src = std.fetchFromGitLab {
      domain = "salsa.debian.org",
      owner = "rousseau",
      repo = "PCSC",
      tag = version,
      hash = "sha256-I4kWToLixfkP0XaONiWqNLXXmz+3n+LafbITfZOxLZw=",
    },
    buildSystem = "meson",
    nativeBuildInputs = {
      nixpkgs.flex,
      nixpkgs["pkg-config"],
      nixpkgs.perl,
      nixpkgs.python3,
    },
    buildInputs = build_inputs,
    postPatch = [[
substituteInPlace meson.build \
  --replace-fail \
    "install_dir : get_option('sysconfdir') / 'default'" \
    "install_dir : '$out/etc/default'"
]],
    postInstall = [[
rm -f "$out/bin/pcsc-spy"
]],
    mesonFlags = meson_flags,
    meta = {
      description = "Middleware to access a smart card using SCard API (PC/SC)",
      homepage = "https://pcsclite.apdu.fr/",
      license = "BSD-3-Clause",
      mainProgram = "pcscd",
    },
  }
end
