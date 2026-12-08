local version = "4.8.30"

return function(platform)
  local configure_flags = {
    "--enable-cxx",
    "--enable-compat185",
  }
  if platform.os == "freebsd" then
    configure_flags[#configure_flags + 1] = "--with-pic"
  end

  local native_inputs = {
    nixpkgs.autoconf269,
    nixpkgs.automake,
    nixpkgs.libtool,
    nixpkgs.updateAutotoolsGnuConfigScriptsHook,
  }

  return std.package {
    pname = "db",
    version = version,
    src = std.fetchurl {
      url = "https://download.oracle.com/berkeley-db/db-" .. version .. ".tar.gz",
      hash = "sha256-4EkaB82yH7mqgnc7u+2ut2OcvQ5/lhR6tGFB4ARdtyo=",
    },
    buildSystem = "autotools",
    patches = {
      std.fetchpatch {
        name = "gcc15.patch",
        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/db/files/db-4.8.30-tls-configure.patch?id=1ae36006c79ef705252f5f7009e79f6add7dc353",
        hash = "sha256-OzQL+kgXtcvhvyleDLuH1abhY4Shb/9IXx4ZkeFbHOA=",
      },
      std.path("clang-4.8.patch"),
      std.path("CVE-2017-10140-4.8-cwd-db_config.patch"),
      std.path("darwin-mutexes-4.8.patch"),
    },
    nativeBuildInputs = native_inputs,
    hardeningDisable = { "format" },
    env = {
      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types",
    },
    preConfigure = [[
pushd dist
cat aclocal/config.m4 >> aclocal/options.m4
autoreconf -fi -Iaclocal -Iaclocal_java
(
  declare -a vars=(
    "DB_VERSION_FAMILY"
    "DB_VERSION_RELEASE"
    "DB_VERSION_MAJOR"
    "DB_VERSION_MINOR"
    "DB_VERSION_PATCH"
    "DB_VERSION_STRING"
    "DB_VERSION_FULL_STRING"
    "DB_VERSION_UNIQUE_NAME"
    "DB_VERSION"
  )
  source RELEASE
  for var in "${vars[@]}"; do
    sed -e "s/__EDIT_${var}__/${!var}/g" -i configure
  done
)
popd
dontAutoreconf=1
cd build_unix
configureScript=../dist/configure
]],
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = [[
rm -rf $out/docs
]],
    meta = {
      description = "Berkeley DB",
      homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html",
    },
  }
end
