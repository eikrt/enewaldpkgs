local version = "1.19"

return function(platform)
  local configure_flags = {
    "--disable-static",
    "--enable-shared",
  }
  local post_patch = [[
sed '/^_GL_WARN_ON_USE (gets/d' -i srclib/stdio.in.h
]]
  local post_build = nil

  if platform.os == "freebsd" then
    configure_flags[#configure_flags + 1] = "--with-pic"
  elseif platform.os == "darwin" then
    post_patch = post_patch .. [[
for iconv_h_in in iconv.h.in iconv.h.build.in; do
  substituteInPlace "include/$iconv_h_in" \
    --replace-fail "#define iconv libiconv" "" \
    --replace-fail "#define iconv_close libiconv_close" "" \
    --replace-fail "#define iconv_open libiconv_open" "" \
    --replace-fail "#define iconv_open_into libiconv_open_into" "" \
    --replace-fail "#define iconvctl libiconvctl" "" \
    --replace-fail "#define iconvlist libiconvlist" ""
done
]]
    post_build = [[
make clean -C lib
NIX_CFLAGS_COMPILE+=" -Wl,-reexport-lcharset -L. " make -C lib -j$NIX_BUILD_CORES SHELL=$SHELL
]]
  end

  return std.package {
    pname = "libiconv",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/libiconv/libiconv-" .. version .. ".tar.gz",
      hash = "sha256-iN2WqMBGTsoUT8eRrmDNMc2O54Mh5nOX4l/AlcShmqY=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { nixpkgs.updateAutotoolsGnuConfigScriptsHook },
    enableParallelBuilding = true,
    postPatch = post_patch,
    configureFlags = configure_flags,
    postBuild = post_build,
    meta = {
      description = "Iconv(3) implementation",
      homepage = "https://www.gnu.org/software/libiconv/",
      license = "LGPL-2.0-or-later",
      mainProgram = "iconv",
    },
  }
end
