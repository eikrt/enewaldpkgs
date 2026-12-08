local version = "6.6"

return function(platform)
  local is_cross = platform.cross ~= nil
  local deps_build_build = {}
  local native_inputs = {
    std.hostTool("updateAutotoolsGnuConfigScriptsHook"),
    std.hostTool("pkg-config"),
  }
  if is_cross then
    deps_build_build = { std.hostTool("cc") }
    native_inputs[#native_inputs + 1] = std.forBuild(function() return enewald.ncurses end)
  end

  local configure_flags = {
    "--with-shared",
    "--enable-pc-files",
    "--enable-symlinks",
    "--with-manpage-format=normal",
    "--disable-stripping",
    "--with-versioned-syms",
    "--without-debug",
    "cf_cv_type_of_bool=bool",
  }
  if platform.os == "freebsd" then
    configure_flags[#configure_flags + 1] = "LDFLAGS=-Wl,--undefined-version"
  end

  local pre_configure = [[
export PKG_CONFIG_LIBDIR="$out/lib/pkgconfig"
mkdir -p "$PKG_CONFIG_LIBDIR"
configureFlagsArray+=(
  "--libdir=$out/lib"
  "--includedir=$out/include"
  "--bindir=$out/bin"
  "--mandir=$out/share/man"
  "--with-pkg-config-libdir=$PKG_CONFIG_LIBDIR"
)
]]
  if is_cross then
    pre_configure = pre_configure .. [[
configureFlagsArray+=("--with-build-cc=${CC_FOR_BUILD:-cc}")
]]
  end

  local abi_ext = platform.os == "darwin" and "6.$dylibtype" or "$dylibtype.6"
  local post_install = string.format([[
rm -f "$out"/lib/*.a
suffix="$(awk -F': ' 'f{print $3; f=0} /default library suffix/{f=1}' config.log)"
if [ -d "$out/include/ncurses$suffix" ] && [ ! -L "$out/include/ncurses$suffix" ]; then
  cp -a "$out/include/ncurses$suffix"/. "$out/include/"
  rm -rf "$out/include/ncurses$suffix"
fi
libs="$(ls "$out/lib/pkgconfig" | tr ' ' '\n' | sed "s,\(.*\)$suffix\.pc,\1,g")"
suffixes="$(echo "$suffix" | awk '{for (i=1; i < length($0); i++) {x=substr($0, i+1, length($0)-i); print x}}')"
cfg=$(basename "$out"/bin/ncurses*-config)
ln -svf . "$out/include/ncurses$suffix"

for newsuffix in $suffixes ""; do
  ln -svf "$cfg" "$out/bin/ncurses$newsuffix-config"
  if [ ! -L "$out/include/ncurses$newsuffix" ]; then
    ln -svf . "$out/include/ncurses$newsuffix"
  fi
  for library in $libs; do
    for dylibtype in so dll dylib; do
      if [ -e "$out/lib/lib${library}$suffix.$dylibtype" ]; then
        ln -svf "lib${library}$suffix.$dylibtype" "$out/lib/lib$library$newsuffix.$dylibtype"
        ln -svf "lib${library}$suffix.%s" "$out/lib/lib$library$newsuffix.%s"
        if [ "ncurses" = "$library" ]; then
          ln -svf "lib${library}$suffix.$dylibtype" "$out/lib/libtinfo$newsuffix.$dylibtype"
          ln -svf "lib${library}$suffix.%s" "$out/lib/libtinfo$newsuffix.%s"
        fi
      fi
    done
    ln -svf "${library}$suffix.pc" "$out/lib/pkgconfig/$library$newsuffix.pc"
  done
done

for library in tinfo tic; do
  for sfx in "" w; do
    ln -svf "ncurses$sfx.pc" "$out/lib/pkgconfig/$library$sfx.pc"
  done
done
]], abi_ext, abi_ext, abi_ext, abi_ext)

  return std.package {
    pname = "ncurses",
    version = version,
    src = std.fetchurl {
      url = "https://invisible-island.net/archives/ncurses/ncurses-" .. version .. ".tar.gz",
      hash = "sha256-NVtMu+2ICwOBoExGYXt2VuNiWF1S6c+Epn4gCbdJ/xE=",
    },
    buildSystem = "autotools",
    depsBuildBuild = deps_build_build,
    nativeBuildInputs = native_inputs,
    postPatch = [[
sed -i '1i #include <stdbool.h>' include/curses.h.in
]],
    preConfigure = pre_configure,
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = post_install,
    meta = {
      description = "Free software emulation of curses in SVR4 and more",
      homepage = "https://www.gnu.org/software/ncurses/",
      license = "MIT",
    },
  }
end
