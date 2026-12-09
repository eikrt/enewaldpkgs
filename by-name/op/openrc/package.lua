local freebsd = require("freebsd")

local version = "0.64.4"

return function(platform)
  local build_inputs = {}
  if platform.os == "freebsd" then
    build_inputs = { freebsd.library("libkvm"), freebsd.library("libutil") }
  elseif platform.os == "linux" then
    -- capabilities for start-stop-daemon / supervise-daemon (--capabilities)
    build_inputs = { nixpkgs.libcap }
  end

  return std.package {
    pname = "openrc",
    version = version,
    src = std.fetchFromGitHub {
      owner = "OpenRC",
      repo = "openrc",
      rev = version,
      hash = "sha256-wgNC93DwjdJe0uBw8esD5r/cRfR5bxoXhBfO1ajGdOw=",
    },
    buildSystem = "meson",
    nativeBuildInputs = { std.hostTool("pkg-config") },
    buildInputs = build_inputs,
    postPatch = [[
substituteInPlace src/librc/rc.h.in \
  --replace-fail '#define RC_SVCDIR               RC_LIBEXECDIR "/init.d"' \
                 '#define RC_SVCDIR               "/run/openrc"'
substituteInPlace sh/init.sh.BSD.in \
  --replace-fail ': ${RC_SVCDIR:=@LIBEXECDIR@/init.d}' ': ${RC_SVCDIR:=/run/openrc}'
]],
    mesonFlags = {
      "--sysconfdir=/etc",
      "-Dpam=false",
      "-Daudit=disabled",
      "-Dselinux=disabled",
      "-Dbash-completions=false",
      "-Dzsh-completions=false",
      "-Dpkgconfig=false",
      '-Dbranding="enewaldOS"',
    },
    installPhase = [[
runHook preInstall
DESTDIR=$PWD/stage meson install --no-rebuild
mkdir -p $out
cp -a stage/$out/. $out/
cp -a stage/etc $out/etc
runHook postInstall
]],
    meta = {
      description = "Dependency-based init/service manager (used by enewaldOS)",
      homepage = "https://github.com/OpenRC/openrc",
      license = "BSD-2-Clause",
    },
  }
end
