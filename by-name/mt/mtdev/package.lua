local version = "1.1.7"

return function(platform)
  return std.package {
    pname = "mtdev",
    version = version,
    src = std.fetchurl {
      url = "https://bitmath.org/code/mtdev/mtdev-" .. version .. ".tar.bz2",
      hash = "sha256-oQetrSEB/srFSsf58OCg3RVdlUGT2lXCNAyX8v8dgU4=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("updateAutotoolsGnuConfigScriptsHook") },
    -- linux/input.h for FreeBSD (headers only)
    buildInputs = platform.os == "freebsd" and { nixpkgs["evdev-proto"] } or {},
    meta = {
      description = "Multitouch Protocol Translation Library",
      homepage = "https://bitmath.org/code/mtdev/",
      license = "MIT",
      mainProgram = "mtdev-test",
    },
  }
end
