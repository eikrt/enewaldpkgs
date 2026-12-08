local version = "1.17.0"

return function(platform)
  local build_inputs = {
    enewald.libcbor,
    enewald.zlib,
  }
  local cmake_flags = {
    "-DCMAKE_INSTALL_LIBDIR=lib",
  }

  if platform.os == "darwin" then
    build_inputs[#build_inputs + 1] = enewald.hidapi
    cmake_flags[#cmake_flags + 1] = "-DUSE_HIDAPI=1"
  elseif platform.os == "linux" then
    build_inputs[#build_inputs + 1] = enewald["libudev-zero"]
    build_inputs[#build_inputs + 1] = enewald.pcsclite
    cmake_flags[#cmake_flags + 1] = "-DNFC_LINUX=1"
    cmake_flags[#cmake_flags + 1] = "-DUSE_PCSC=1"
  end

  return std.package {
    pname = "libfido2",
    version = version,
    src = std.fetchurl {
      url = "https://developers.yubico.com/libfido2/Releases/libfido2-" .. version .. ".tar.gz",
      hash = "sha256-wQEsiHHXG2WHL9X/Gp1rCDilVoOgPoW6l0ec5XEpxzY=",
    },
    buildSystem = "cmake",
    nativeBuildInputs = { std.hostTool("pkg-config") },
    buildInputs = build_inputs,
    propagatedBuildInputs = { enewald.openssl },
    hardeningDisable = { "fortify3" },
    postPatch = [[
substituteInPlace CMakeLists.txt --replace-fail "-D_POSIX_C_SOURCE=200809L" "-D_POSIX_C_SOURCE=202405L"
]],
    preConfigure = [[
cmakeFlagsArray+=("-DUDEV_RULES_DIR=$out/etc/udev/rules.d")
]],
    cmakeFlags = cmake_flags,
    meta = {
      description = "Provides library functionality for FIDO 2.0, including communication with a device over USB",
      homepage = "https://github.com/Yubico/libfido2",
      license = "BSD-2-Clause",
    },
  }
end
