local version = "5.8.4"

return function(platform)
  local is_cross = platform.cross ~= nil
  local native_inputs = {}
  if platform.os == "openbsd" then
    native_inputs = { std.hostTool("autoreconfHook") }
  end

  return std.package {
    pname = "xz",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/tukaani-project/xz/releases/download/v" .. version .. "/xz-" .. version .. ".tar.xz",
      hash = "sha256-TOJAOP1CIeDRO8Gi3npNtW6QuSs791Mh9sFL5z9l3ks=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = native_inputs,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    postPatch = [[
substituteInPlace ./build-aux/config.guess --replace-fail /usr/bin/uname uname
]],
    preConfigure = "CONFIG_SHELL=/bin/sh",
    preCheck = [[
patchShebangs tests
]],
    postInstall = "rm -rf $out/share/doc",
    meta = {
      description = "General-purpose data compression software, successor of LZMA",
      homepage = "https://tukaani.org/xz/",
      license = "GPL-2.0-or-later",
      mainProgram = "xz",
    },
  }
end
