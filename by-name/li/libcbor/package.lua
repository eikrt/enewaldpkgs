local version = "0.14.0"

return function(platform)
  local is_cross = platform.cross ~= nil
  local do_check = not is_cross
  local cmake_flags = { "-DBUILD_SHARED_LIBS=ON" }
  if do_check then
    cmake_flags[#cmake_flags + 1] = "-DWITH_TESTS=ON"
  end

  return std.package {
    pname = "libcbor",
    version = version,
    src = std.fetchFromGitHub {
      owner = "PJK",
      repo = "libcbor",
      tag = "v" .. version,
      hash = "sha256-zjajNtj4jKbt3pLjfLrgtYljyMDYJtnzAC5JPdt+Wys=",
    },
    buildSystem = "cmake",
    buildInputs = { enewald.cmocka },
    cmakeBuildDir = "build.dir",
    cmakeFlags = cmake_flags,
    doCheck = do_check,
    meta = {
      description = "CBOR protocol implementation for C and others",
      homepage = "https://github.com/PJK/libcbor",
      license = "MIT",
    },
  }
end
