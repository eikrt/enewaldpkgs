local version = "3.5.8"

local function configure_script_for(platform)
  local target = platform.target
  local is_cross = platform.cross ~= nil
  if target == "aarch64-darwin" then
    return "./Configure darwin64-arm64-cc"
  elseif target == "x86_64-linux" then
    return "./Configure linux-x86_64"
  elseif target == "riscv64-linux" then
    return "./Configure linux64-riscv64"
  elseif not is_cross then
    return "./config"
  elseif platform.os == "freebsd" or platform.os == "openbsd" or platform.os == "netbsd" then
    if target:find("x86_64") then
      return "./Configure BSD-x86_64"
    else
      return "./Configure BSD-generic64"
    end
  elseif platform.os == "linux" then
    if target:find("x86_64") then
      return "./Configure linux-x86_64"
    else
      return "./Configure linux-generic64"
    end
  end
  return "./config"
end

return function(platform)
  local is_cross = platform.cross ~= nil
  local cert_patch = platform.os == "darwin"
    and std.path("use-etc-ssl-certs-darwin.patch")
    or std.path("use-etc-ssl-certs.patch")

  local configure_flags = {
    "shared",
    "--libdir=lib",
    "--openssldir=etc/ssl",
  }
  if platform.target:find("x86_64") then
    configure_flags[#configure_flags + 1] = "enable-ec_nistp_64_gcc_128"
  end
  if platform.os == "linux" then
    configure_flags[#configure_flags + 1] = "enable-ktls"
  end
  if platform.target:find("aarch64") then
    configure_flags[#configure_flags + 1] = "no-afalgeng"
  end
  if platform.os == "openbsd" then
    configure_flags[#configure_flags + 1] = "no-devcryptoeng"
  end
  if is_cross then
    configure_flags[#configure_flags + 1] = "disable-tests"
  end

  local post_patch = [[
patchShebangs Configure
substituteInPlace config --replace '/usr/bin/env' "$(type -P env)"
]]
  if platform.os == "freebsd" then
    post_patch = post_patch .. [[
rm -f test/recipes/82-test_ocsp_cert_chain.t
]]
  end

  return std.package {
    pname = "openssl",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/openssl/openssl/releases/download/openssl-" .. version .. "/openssl-" .. version .. ".tar.gz",
      hash = "sha256-qPhKOZGOxkFc52XZtCnTE7qXuBQxacFy5zS5UURk9bI=",
    },
    buildSystem = "autotools",
    patches = {
      std.path("nix-ssl-cert-file.patch"),
      std.path("openssl-disable-kernel-detection.patch"),
      cert_patch,
    },
    postPatch = post_patch,
    nativeBuildInputs = { std.hostTool("makeBinaryWrapper"), std.hostTool("perl") },
    configureScript = configure_script_for(platform),
    configurePlatforms = {},
    dontAddStaticConfigureFlags = true,
    configureFlags = configure_flags,
    makeFlags = {
      "MANDIR=$(out)/share/man",
      "MANSUFFIX=ssl",
    },
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = [[
if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then
  rm -f "$out/lib/"*.a
fi
makeWrapper $out/bin/openssl $out/bin/c_rehash --add-flags "rehash"
rm -rf $out/etc/ssl/misc
rmdir $out/etc/ssl/certs $out/etc/ssl/private 2>/dev/null || true
]],
    postFixup = [[
rm -rf $out/lib/cmake
]],
    meta = {
      description = "Cryptographic library that implements the SSL and TLS protocols",
      homepage = "https://www.openssl.org/",
      license = "Apache-2.0",
      mainProgram = "openssl",
    },
  }
end
