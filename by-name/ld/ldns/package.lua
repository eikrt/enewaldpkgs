local version = "1.9.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local configure_flags = {
    "--with-drill",
    "--disable-gost",
    "--with-examples",
  }
  if is_cross then
    configure_flags[#configure_flags + 1] = "ac_cv_func_malloc_0_nonnull=yes"
    configure_flags[#configure_flags + 1] = "ac_cv_func_realloc_0_nonnull=yes"
  end

  return std.package {
    pname = "ldns",
    version = version,
    src = std.fetchurl {
      url = "https://www.nlnetlabs.nl/downloads/ldns/ldns-" .. version .. ".tar.gz",
      hash = "sha256-tST6IZlLboNCAM64wn8bhL2lmC/jVwbwWBlsB525TV0=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("perl"), std.hostTool("autoreconfHook") },
    buildInputs = { enewald.openssl, enewald["dns-root-data"] },
    postPatch = [[
patchShebangs doc/doxyparse.pl
]],
    preConfigure = [[
for p in $buildInputs; do
  if [ -e "$p/include/openssl/ssl.h" ]; then
    configureFlagsArray+=("--with-ssl=$p")
  fi
  if [ -e "$p/root.key" ]; then
    configureFlagsArray+=("--with-trust-anchor=$p/root.key")
  fi
done
]],
    configureFlags = configure_flags,
    doCheck = false,
    meta = {
      description = "Library with the aim of simplifying DNS programming in C",
      homepage = "https://www.nlnetlabs.nl/projects/ldns/",
      license = "BSD-3-Clause",
      mainProgram = "drill",
    },
  }
end
