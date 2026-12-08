local version = "1.0.30"

return function(platform)
  local enable_udev = platform.os == "linux"
  local prop_inputs = {}
  local configure_flags = {}
  if enable_udev then
    prop_inputs = { enewald["libudev-zero"] }
  else
    configure_flags = { "--disable-udev" }
  end

  return std.package {
    pname = "libusb",
    version = version,
    src = std.fetchFromGitHub {
      owner = "libusb",
      repo = "libusb",
      rev = "v" .. version,
      hash = "sha256-qgs8h1vSqJg2muBDWN5nJlvaMjGYZnwMg1m07rqzHco=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = {
      nixpkgs["pkg-config"],
      nixpkgs.autoreconfHook,
    },
    propagatedBuildInputs = prop_inputs,
    configureFlags = configure_flags,
    meta = {
      description = "Cross-platform user-mode USB device library",
      homepage = "https://libusb.info/",
      license = "LGPL-2.1-or-later",
    },
  }
end
