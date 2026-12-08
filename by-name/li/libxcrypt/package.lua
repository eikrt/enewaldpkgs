local version = "4.5.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local make_flags = {}
  if platform.os == "freebsd" then
    make_flags = { "LDFLAGS+=-Wl,--undefined-version" }
  end

  return std.package {
    pname = "libxcrypt",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/besser82/libxcrypt/releases/download/v" .. version .. "/libxcrypt-" .. version .. ".tar.xz",
      hash = "sha256-cVE6McAaQovM1TZ6Mv2V8RXW2sUPtbYMd51ceUKuwHE=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { nixpkgs.perl },
    postPatch = [[
substituteInPlace ./build-aux/m4-autogen/config.guess --replace-fail /usr/bin/uname uname
]],
    configureFlags = {
      "--enable-hashes=strong",
      "--enable-obsolete-api=glibc",
      "--disable-failure-tokens",
      "--disable-werror",
    },
    makeFlags = make_flags,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    meta = {
      description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others",
      homepage = "https://github.com/besser82/libxcrypt/",
      license = "LGPL-2.1-or-later",
    },
  }
end
