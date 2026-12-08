local version = "1.6.3"

return function(platform)
  local env = {}
  if platform.os == "freebsd" then
    env.NIX_LDFLAGS = "--undefined-version"
  end

  return std.package {
    pname = "keyutils",
    version = version,
    src = std.fetchurl {
      url = "https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/snapshot/keyutils-" .. version .. ".tar.gz",
      hash = "sha256-ph1XBhNq5MBb1I+GGGvP29iN2L1RB+Phlckkz8Gzm7Q=",
    },
    buildSystem = "make",
    patches = {
      std.path("conf-symlink.patch"),
      std.path("0001-Remove-unused-function-after_eq.patch"),
      std.path("pkg-config-static.patch"),
      std.fetchurl {
        name = "s390-size-t.patch",
        url = "https://lore.kernel.org/keyrings/20230301134250.301819-1-hi@alyssa.is/raw",
        hash = "sha256-OrC81ewNhgUX/D9xCHiu9m4c+9HsWTRgo4U7JHDnb7E=",
      },
    },
    buildInputs = { enewald["bash-noninteractive"] },
    postPatch = [[
substituteInPlace Makefile \
  --replace-fail \
    'VCPPFLAGS	:= -DPKGBUILD="\"$(shell date -u +%F)\""' \
    'VCPPFLAGS	:= -DPKGBUILD="\"$(date -ud "@$SOURCE_DATE_EPOCH" +%F)\""'
]],
    enableParallelBuilding = true,
    env = env,
    installFlags = {
      "ETCDIR=$(out)/etc",
      "BINDIR=$(out)/bin",
      "SBINDIR=$(out)/sbin",
      "SHAREDIR=$(out)/share/keyutils",
      "MANDIR=$(out)/share/man",
      "INCLUDEDIR=$(out)/include",
      "LIBDIR=$(out)/lib",
      "USRLIBDIR=$(out)/lib",
    },
    meta = {
      description = "Tools used to control the Linux kernel key management system",
      homepage = "https://people.redhat.com/dhowells/keyutils/",
      license = "GPL-2.0-or-later",
    },
  }
end
