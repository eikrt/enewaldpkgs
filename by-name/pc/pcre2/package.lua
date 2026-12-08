local version = "10.48"

return function(platform)
  local jit = platform.target:find("s390x") and "no" or "auto"
  return std.package {
    pname = "pcre2",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-" .. version .. "/pcre2-" .. version .. ".tar.bz2",
      hash = "sha256-tsaP3286wxOItQqon/D8ScAMmHwW57UUZJHRIAPyyO0=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("updateAutotoolsGnuConfigScriptsHook") },
    enableParallelBuilding = true,
    configureFlags = {
      "--enable-pcre2-16",
      "--enable-pcre2-32",
      "--enable-jit=" .. jit,
    },
    meta = {
      description = "Perl Compatible Regular Expressions",
      homepage = "https://www.pcre.org/",
      license = "BSD-3-Clause",
    },
  }
end
