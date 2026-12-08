local version = "20230627"

return std.package {
  pname = "openpam",
  version = version,
  src = std.fetchurl {
    url = "mirror://sourceforge/openpam/openpam/Ximenia/openpam-" .. version .. ".tar.gz",
    hash = "sha256-DZrI9bVaYkH1Bz8T7/HpVGFCLEWsGjBEXX4QaOkdtP0=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = {
    nixpkgs.autoreconfHook,
    nixpkgs["pkg-config"],
  },
  meta = {
    description = "Open source PAM library that focuses on simplicity, correctness, and cleanliness",
    homepage = "https://www.openpam.org",
    license = "BSD-3-Clause",
  },
}
