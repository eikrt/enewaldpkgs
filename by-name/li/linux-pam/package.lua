local version = "1.7.2"

return std.package {
  pname = "linux-pam",
  version = version,
  src = std.fetchFromGitHub {
    owner = "linux-pam",
    repo = "linux-pam",
    tag = "v" .. version,
    hash = "sha256-V3XQqolinh+MqUefMDYJF9zP4fBJTHc7YKN+NEGjx1g=",
  },
  buildSystem = "meson",
  patches = {
    std.fetchpatch {
      name = "secure-opendir-fix-error-handling.patch",
      url = "https://github.com/linux-pam/linux-pam/commit/dd62bac17221911106de165607c6925ea54b18d1.patch?full_index=1",
      hash = "sha256-ddgDYdVfdXfTaMFV1hO3RJX9w1NHmE7yi3PxsHOdpvY=",
    },
  },
  depsBuildBuild = { nixpkgs.stdenv.cc },
  nativeBuildInputs = {
    nixpkgs.flex,
    nixpkgs["pkg-config"],
    nixpkgs.gettext,
  },
  buildInputs = {
    enewald.db,
    enewald.libxcrypt,
    enewald["bash-noninteractive"],
  },
  postPatch = [[
substituteInPlace modules/module-meson.build \
  --replace-fail "sbindir / 'unix_chkpwd'" "'/run/wrappers/bin/unix_chkpwd'"
]],
  preConfigure = [[
mesonFlagsArray+=("-Dvendordir=$out/etc")
]],
  mesonFlags = {
    "-Ddocs=disabled",
    "-Dlogind=disabled",
    "-Daudit=disabled",
    "-Dpam_lastlog=enabled",
    "-Dpam_unix=enabled",
    "-Dsysconfdir=etc",
    "-Delogind=disabled",
    "-Deconf=disabled",
    "-Dselinux=disabled",
    "-Dnis=disabled",
    "-Dxtests=false",
    "-Dexamples=false",
  },
  enableParallelBuilding = true,
  doCheck = false,
  meta = {
    description = "Pluggable Authentication Modules, a flexible mechanism for authenticating user",
    homepage = "https://github.com/linux-pam/linux-pam",
    license = "BSD-3-Clause",
  },
}
