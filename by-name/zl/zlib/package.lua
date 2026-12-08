local version = "1.3.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local env = {}
  if platform.os ~= "darwin" then
    env.NIX_CFLAGS_COMPILE = "-static-libgcc"
  end
  if platform.os == "freebsd" then
    env.NIX_LDFLAGS = "--undefined-version"
  end

  return std.package {
    pname = "zlib",
    version = version,
    src = std.fetchurl {
      url = "https://github.com/madler/zlib/releases/download/v" .. version .. "/zlib-" .. version .. ".tar.gz",
      hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=",
    },
    buildSystem = "autotools",
    patches = { std.path("export-variable.patch") },
    postPatch = [[
ar_bin="${AR:-ar}"
substituteInPlace configure \
  --replace-fail '/usr/bin/libtool' "$ar_bin" \
  --replace-fail 'AR="libtool"' "AR=\"$ar_bin\"" \
  --replace-fail 'ARFLAGS="-o"' 'ARFLAGS="-r"'
]],
    preConfigure = is_cross and [[
export CHOST="${CC%-*}"
]] or nil,
    configureFlags = { "--shared" },
    dontDisableStatic = true,
    dontAddStaticConfigureFlags = true,
    dontStrip = is_cross,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    env = env,
    postInstall = platform.os == "darwin" and [[
for file in $out/lib/*.so* $out/lib/*.dylib* ; do
  [ -e "$file" ] || continue
  ${INSTALL_NAME_TOOL:-install_name_tool} -id "$file" "$file"
done
]] or nil,
    meta = {
      description = "Lossless data-compression library",
      homepage = "https://zlib.net",
      license = "Zlib",
    },
  }
end
