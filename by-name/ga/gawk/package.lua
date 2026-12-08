local version = "5.4.1"

return function(platform)
  local env = {}
  if platform.os == "darwin" then
    env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration"
  end

  return std.package {
    pname = "gawk",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/gawk/gawk-" .. version .. ".tar.xz",
      hash = "sha256-B/b3NCt/6+QxP8LCVCrZPWT+IK2HFyABCfEFqCb1/Tc=",
    },
    buildSystem = "autotools",
    patches = { std.path("node-struct-without-gmp-mpfr.patch") },
    nativeBuildInputs = { nixpkgs.autoreconfHook, nixpkgs.texinfo },
    configureFlags = { "--without-readline" },
    env = env,
    preBuild = [[
makeFlagsArray+=("AR=${AR:-ar}")
]],
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = [[
rm -f "$out"/bin/gawkbug
rm -f "$out"/bin/gawk-*
ln -sf gawk.1 "$out"/share/man/man1/awk.1
]],
    meta = {
      description = "GNU implementation of the Awk programming language",
      homepage = "https://www.gnu.org/software/gawk/",
      license = "GPL-3.0-or-later",
      mainProgram = "gawk",
    },
  }
end
