local freebsd = require("freebsd")

local version = "6.8.2"

return function(platform)
  local build_inputs = {}
  local configure_flags = {}
  if platform.os == "freebsd" then
    build_inputs = { freebsd.library("libpam") }
  elseif platform.os == "linux" then
    build_inputs = { enewald.pam }
    configure_flags = { "--with-timestamp" }
  end

  return std.package {
    pname = "doas",
    version = version,
    src = std.fetchFromGitHub {
      owner = "Duncaen",
      repo = "OpenDoas",
      rev = "v" .. version,
      hash = "sha256-9uOQ2Ta5HzEpbCz2vbqZEEksPuIjL8lvmfmynfqxMeM=",
    },
    buildSystem = "autotools",
    dontDisableStatic = true,
    dontAddStaticConfigureFlags = true,
    configureFlags = configure_flags,
    postPatch = [[
sed -i '/\(chown\|chmod\)/d' GNUmakefile
]],
    nativeBuildInputs = { std.hostTool("bison") },
    buildInputs = build_inputs,
    meta = {
      description = "Executes the given command as another user",
      homepage = "https://github.com/Duncaen/OpenDoas",
      license = "ISC",
      mainProgram = "doas",
    },
  }
end
