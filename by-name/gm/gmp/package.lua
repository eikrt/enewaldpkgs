local version = "6.3.0"

return function(platform)
  local is_cross = platform.cross ~= nil
  local configure_flags = {
    "--with-pic",
    "CFLAGS=-std=c99",
    "--enable-cxx",
  }
  if platform.target:find("x86_64") or platform.target:find("i686") then
    configure_flags[#configure_flags + 1] = "--enable-fat"
  else
    configure_flags[#configure_flags + 1] = "--disable-fat"
  end
  if platform.os == "darwin" then
    configure_flags[#configure_flags + 1] = "CPPFLAGS=-fexceptions"
    configure_flags[#configure_flags + 1] = "ABI=64"
  end

  return std.package {
    pname = "gmp",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/gmp/gmp-" .. version .. ".tar.bz2",
      hash = "sha256-rCghGnz7YJuuLiyNYFjWbI/pZDT3QM9v4uR7AA0cIMs=",
    },
    buildSystem = "autotools",
    depsBuildBuild = { std.hostTool("cc") },
    nativeBuildInputs = { std.hostTool("m4") },
    preConfigure = [[
configureFlagsArray+=("--build=${buildPlatform:-$MACHTYPE}")
]],
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    meta = {
      description = "GNU multiple precision arithmetic library",
      homepage = "https://gmplib.org/",
      license = "LGPL-3.0-or-later",
    },
  }
end
