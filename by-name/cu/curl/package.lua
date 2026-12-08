local version = "8.22.0"

return function(platform)
  local is_cross = platform.cross ~= nil
  local gss_support = not (platform.os == "darwin" and is_cross)

  local native_inputs = {
    nixpkgs["pkg-config"],
    nixpkgs.perl,
  }
  if platform.os == "openbsd" then
    native_inputs[#native_inputs + 1] = nixpkgs.autoreconfHook
  end

  local prop_inputs = {
    enewald.nghttp2,
    enewald.openssl,
    enewald.libssh2,
    enewald.zlib,
  }
  if gss_support then
    prop_inputs[#prop_inputs + 1] = enewald.krb5
  end

  local configure_flags = {
    "--enable-versioned-symbols",
    "--disable-manual",
    "--disable-ares",
    "--disable-ldap",
    "--disable-ldaps",
    "--disable-websockets",
    "--with-ca-fallback",
    "--without-nghttp3",
    "--without-ngtcp2",
    "--without-rustls",
    "--without-zstd",
    "--without-libpsl",
    "--without-brotli",
    "--without-gnutls",
    "--without-libidn2",
  }
  if is_cross then
    configure_flags[#configure_flags + 1] = "--with-random=/dev/urandom"
  end
  if platform.os == "darwin" then
    configure_flags[#configure_flags + 1] = "--without-ca-bundle"
    configure_flags[#configure_flags + 1] = "--without-ca-path"
  end

  local pre_configure = string.format([[
sed -e 's|/usr/bin|/no-such-path|g' -i.bak configure
rm -f src/tool_hugehelp.c
export CXX="${CXX:-c++}"
export CXXCPP="${CXX:-c++} -E"
for p in $propagatedBuildInputs; do
  if [ -e "$p/include/openssl/ssl.h" ]; then
    configureFlagsArray+=("--with-openssl=$p")
  fi
  if [ -e "$p/include/libssh2.h" ]; then
    configureFlagsArray+=("--with-libssh2=$p")
  fi
  %s
done
]], gss_support and [[
  if [ -e "$p/include/gssapi/gssapi.h" ]; then
    configureFlagsArray+=("--with-gssapi=$p")
  fi
]] or "")

  local post_install = [[
make -C scripts install
]]
  if is_cross then
    post_install = post_install .. [[
patchShebangs --host "$out/bin"
]]
  end

  return std.package {
    pname = "curl",
    version = version,
    src = std.fetchurl {
      url = "https://curl.haxx.se/download/curl-" .. version .. ".tar.xz",
      hash = "sha256-9+866KIuUh8omAP+k1Q+tkwym1iqc6niJN/ZFaKl9Pc=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = native_inputs,
    buildInputs = { enewald.bash },
    propagatedBuildInputs = prop_inputs,
    postPatch = [[
substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
for f in scripts/*; do
  if [ "$f" = "scripts/wcurl" ]; then
    patchShebangs --host "$f"
  else
    patchShebangs --build "$f"
  fi
done
]],
    preConfigure = pre_configure,
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = post_install,
    meta = {
      description = "Command line tool for transferring files with URL syntax",
      homepage = "https://curl.se/",
      license = "curl",
      mainProgram = "curl",
    },
  }
end
