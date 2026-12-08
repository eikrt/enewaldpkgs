local version = "1.0.8"

return function(platform)
  return std.package {
    pname = "bzip2",
    version = version,
    src = std.fetchurl {
      url = "https://sourceware.org/pub/bzip2/bzip2-" .. version .. ".tar.gz",
      hash = "sha256-q1oDF27hBtPw+pDjgdpHjdrkBZGBU8yiSOaCzQxKImk=",
    },
    buildSystem = "autotools",
    patchFlags = { "-p0" },
    patches = {
      std.path("CVE-2026-42250.patch"),
      std.path("bzip2-1.0.6.2-autoconfiscated.patch"),
    },
    postPatch = [[
substituteInPlace configure.ac \
  --replace-fail 'AC_INIT([bzip2], [1.0.6],' 'AC_INIT([bzip2], [1.0.8],' \
  --replace-fail 'BZIP2_LT_REVISION=6' 'BZIP2_LT_REVISION=8'
]],
    nativeBuildInputs = { std.hostTool("autoreconfHook") },
    enableParallelBuilding = true,
    postInstall = platform.os ~= "darwin" and [[
ln -sf $out/lib/libbz2.so.1.0.* $out/lib/libbz2.so.1.0
]] or nil,
    meta = {
      description = "High-quality data compression program",
      homepage = "https://www.sourceware.org/bzip2",
      license = "bzip2-1.0.6",
      mainProgram = "bzip2",
    },
  }
end
