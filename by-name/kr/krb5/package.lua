local version = "1.22.2"

return function(platform)
  local is_cross = platform.cross ~= nil
  local patches = {
    std.path("CVE-2026-11850.patch"),
    std.path("CVE-2026-40355-and-CVE-2026-40356.patch"),
  }
  if platform.os == "freebsd" then
    patches[#patches + 1] = std.fetchpatch {
      name = "fix-missing-ENODATA.patch",
      url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d",
      extraPrefix = "",
      hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=",
    }
  end

  local native_inputs = {
    nixpkgs.byacc,
    nixpkgs.perl,
    nixpkgs["pkg-config"],
  }
  if platform.os == "darwin" then
    native_inputs[#native_inputs + 1] = nixpkgs.darwin.bootstrap_cmds
  end

  local build_inputs = {
    enewald.openssl,
    enewald["bash-noninteractive"],
    enewald.libedit,
  }
  if platform.os == "linux" then
    build_inputs[#build_inputs + 1] = enewald.keyutils
  end

  local configure_flags = {
    "--localstatedir=/var/lib",
    "--without-ldap",
    "--with-libedit",
    "--without-system-verto",
  }
  if platform.os == "freebsd" then
    configure_flags[#configure_flags + 1] = "WARN_CFLAGS="
  end
  if is_cross then
    configure_flags[#configure_flags + 1] = "krb5_cv_attr_constructor_destructor=yes,yes"
    configure_flags[#configure_flags + 1] = "ac_cv_func_regcomp=yes"
    configure_flags[#configure_flags + 1] = "ac_cv_printf_positional=yes"
  end

  return std.package {
    pname = "krb5",
    version = version,
    src = std.fetchurl {
      url = "https://kerberos.org/dist/krb5/1.22/krb5-" .. version .. ".tar.gz",
      hash = "sha256-MkP/vI6k1Kwi3cfdKh3FTFeHTEBki2D/lwCXY1VOrxM=",
    },
    buildSystem = "autotools",
    sourceRoot = "krb5-" .. version .. "/src",
    patches = patches,
    nativeBuildInputs = native_inputs,
    buildInputs = build_inputs,
    env = {
      NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-error=discarded-qualifiers",
    },
    postPatch = [[
ld_bin="${LD:-ld}"
substituteInPlace config/shlib.conf --replace "'ld " "'$ld_bin "
substituteInPlace ./config/config.guess --replace-fail /usr/bin/uname uname
]],
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = false,
    meta = {
      description = "MIT Kerberos 5",
      homepage = "http://web.mit.edu/kerberos/",
      license = "MIT",
    },
  }
end
