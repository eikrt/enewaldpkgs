local version = "2.10"

return function(platform)
  local is_cross = platform.cross ~= nil
  return std.package {
    pname = "lzo",
    version = version,
    src = std.fetchurl {
      url = "https://www.oberhumer.com/opensource/lzo/download/lzo-" .. version .. ".tar.gz",
      hash = "sha256-wPiSlDIIJm+bZUOzrjCPq2KExckOYnkxRG+0m0IhoHI=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("updateAutotoolsGnuConfigScriptsHook") },
    configureFlags = { "--enable-shared" },
    enableParallelBuilding = true,
    doCheck = not is_cross,
    meta = {
      description = "Real-time data (de)compression library",
      homepage = "http://www.oberhumer.com/opensource/lzo",
      license = "GPL-2.0-or-later",
    },
  }
end
