local version = "1.5.7"

return function(platform)
  local is_cross = platform.cross ~= nil
  local native_inputs = {}
  if platform.os == "darwin" then
    native_inputs = { nixpkgs.fixDarwinDylibNames }
  end

  local post_install = nil
  if not is_cross then
    post_install = [[
cp contrib/pzstd/pzstd "$out/bin/pzstd"
]]
    if platform.os == "darwin" then
      post_install = post_install .. [[
install_name_tool -change @rpath/libzstd.1.dylib "$out/lib/libzstd.1.dylib" "$out/bin/pzstd"
]]
    end
  end

  return std.package {
    pname = "zstd",
    version = version,
    src = std.fetchFromGitHub {
      owner = "facebook",
      repo = "zstd",
      tag = "v" .. version,
      hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=",
    },
    buildSystem = "cmake",
    nativeBuildInputs = native_inputs,
    buildInputs = { enewald["bash-noninteractive"] },
    cmakeDir = "../build/cmake",
    dontUseCmakeBuildDir = true,
    preConfigure = [[
mkdir -p build_ && cd build_
]],
    cmakeFlags = {
      "-DZSTD_BUILD_SHARED:BOOL=ON",
      "-DZSTD_BUILD_STATIC:BOOL=OFF",
      "-DZSTD_BUILD_CONTRIB:BOOL=" .. (is_cross and "OFF" or "ON"),
      "-DZSTD_PROGRAMS_LINK_SHARED:BOOL=ON",
      "-DZSTD_LEGACY_SUPPORT:BOOL=OFF",
      "-DZSTD_BUILD_TESTS:BOOL=OFF",
    },
    doCheck = false,
    preInstall = [[
substituteInPlace ../programs/zstdgrep \
  --replace ":-zstdcat" ":-$out/bin/zstdcat"
substituteInPlace ../programs/zstdless \
  --replace "zstdcat" "$out/bin/zstdcat"
]],
    postInstall = post_install,
    meta = {
      description = "Zstandard real-time compression algorithm",
      homepage = "https://facebook.github.io/zstd/",
      license = "BSD-3-Clause",
      mainProgram = "zstd",
    },
  }
end
