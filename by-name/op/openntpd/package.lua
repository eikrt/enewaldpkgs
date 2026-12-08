local version = "6.8p1"

return std.package {
  pname = "openntpd",
  version = version,
  src = std.fetchurl {
    url = "mirror://openbsd/OpenNTPD/openntpd-" .. version .. ".tar.gz",
    hash = "sha256-hYLbg4o5kVPUoX8qdlGLY4zDAg9YAoV1v1QSdRj1WkY=",
  },
  buildSystem = "autotools",
  postPatch = [[
sed -i '20i#include <sys/cdefs.h>' src/ntpd.h
sed -i '19i#include <sys/cdefs.h>' src/log.c
]],
  configureFlags = {
    "--with-privsep-path=/var/empty",
    "--with-privsep-user=ntp",
    "--sysconfdir=/etc",
    "--localstatedir=/var",
    "--with-cacert=/etc/ssl/certs/ca-certificates.crt",
  },
  -- Cross builds can't run configure's __progname check; FreeBSD's libc has it.
  env = { ac_cv_libc_defines___progname = "yes" },
  buildInputs = { enewald.libressl },
  installFlags = { "sysconfdir=$(out)/etc", "localstatedir=$(TMPDIR)" },
  meta = {
    description = "OpenBSD NTP daemon (Debian port)",
    homepage = "https://www.openntpd.org/",
    license = "BSD-3-Clause",
  },
}
