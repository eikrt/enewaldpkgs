local version = "0.15.0"

return function(platform)
  local build_inputs = {}
  if platform.os == "linux" then
    build_inputs = {
      enewald.libusb,
      enewald["libudev-zero"],
    }
  elseif platform.os ~= "darwin" then
    build_inputs = { enewald.libusb }
  end

  return std.package {
    pname = "hidapi",
    version = version,
    src = std.fetchFromGitHub {
      owner = "libusb",
      repo = "hidapi",
      rev = "hidapi-" .. version,
      hash = "sha256-o6IZRG42kTa7EQib9eaV1HGyjaGgeCabk+8fyQTm/0s=",
    },
    buildSystem = "cmake",
    nativeBuildInputs = { nixpkgs["pkg-config"] },
    buildInputs = build_inputs,
    postPatch = [[
substituteInPlace libusb/hid.c \
  --replace-fail '#if defined(__FreeBSD__) && __FreeBSD__ < 10' '#if 0'
]],
    enableParallelBuilding = true,
    meta = {
      description = "Library for communicating with USB and Bluetooth HID devices",
      homepage = "https://github.com/libusb/hidapi",
      license = "BSD-3-Clause",
    },
  }
end
