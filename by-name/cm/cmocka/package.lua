local version = "2.0.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local do_check = not is_cross
  local cmake_flags = {}
  if do_check then
    cmake_flags[#cmake_flags + 1] = "-DUNIT_TESTING=ON"
  end

  return std.package {
    pname = "cmocka",
    version = version,
    src = std.fetchurl {
      url = "https://cmocka.org/files/2.0/cmocka-" .. version .. ".tar.xz",
      hash = "sha256-OfkvNmvfPxoCr02nW0pcUt9sn35zbH1l3hMoP58O9BY=",
    },
    buildSystem = "cmake",
    patches = { std.path("uintptr_t.patch") },
    cmakeFlags = cmake_flags,
    doCheck = do_check,
    meta = {
      description = "Lightweight library to simplify and generalize unit tests for C",
      homepage = "https://cmocka.org/",
      license = "Apache-2.0",
    },
  }
end
