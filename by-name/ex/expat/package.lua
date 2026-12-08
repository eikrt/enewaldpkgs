local version = "2.8.5"
local tag = "R_" .. version:gsub("%.", "_")

return function(platform)
  local is_cross = platform.cross ~= nil
  local configure_flags = {}
  if platform.os == "freebsd" then
    configure_flags = { "--with-pic" }
  end

  return std.package {
    pname = "expat",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/libexpat/libexpat/releases/download/" .. tag .. "/expat-" .. version .. ".tar.xz",
      hash = "sha256-HnJ7iTPsUad6mp2a/PjmiLzkXZB8E+Nqtzk/425wMYI=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { nixpkgs.updateAutotoolsGnuConfigScriptsHook },
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    preCheck = [[
patchShebangs ./run.sh ./test-driver-wrapper.sh
]],
    meta = {
      description = "Stream-oriented XML parser library written in C",
      homepage = "https://libexpat.github.io/",
      license = "MIT",
      mainProgram = "xmlwf",
    },
  }
end
