local version = "2.3.3"

return function(platform)
  local env = {}
  if platform.os == "freebsd" then
    env.NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700"
  end

  return std.package {
    pname = "zlib-ng",
    version = version,
    src = std.fetchFromGitHub {
      owner = "zlib-ng",
      repo = "zlib-ng",
      tag = version,
      hash = "sha256-6GlHCnx9dQtmViPnvHnMS+l9Z+g6M8ynrSxLhLtmAKU=",
    },
    buildSystem = "cmake",
    nativeBuildInputs = { nixpkgs["pkg-config"] },
    env = env,
    cmakeFlags = {
      "-DBUILD_SHARED_LIBS=ON",
      "-DINSTALL_UTILS=OFF",
      "-DZLIB_ENABLE_TESTS=OFF",
    },
    meta = {
      description = "Zlib data compression library for the next generation systems",
      homepage = "https://github.com/zlib-ng/zlib-ng",
      license = "Zlib",
    },
  }
end
