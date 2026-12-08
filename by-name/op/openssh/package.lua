local version = "10.5p1"

return function(platform)
  local build_inputs = {
    enewald.zlib,
    enewald.libedit,
    enewald.openssl,
    enewald.ldns,
    enewald.libfido2,
  }
  local configure_flags = {
    "--localstatedir=/var",
    "--with-pid-dir=/run",
    "--with-mantype=doc",
    "--with-libedit=yes",
    "--with-ldns",
    "--with-security-key-builtin=yes",
    "--disable-strip",
  }
  if platform.os == "linux" then
    build_inputs[#build_inputs + 1] = enewald.pam
    configure_flags[#configure_flags + 1] = "--with-pam"
  else
    configure_flags[#configure_flags + 1] = "--without-pam"
  end
  if platform.os == "darwin" then
    configure_flags[#configure_flags + 1] = "--disable-libutil"
  end

  return std.package {
    pname = "openssh",
    version = version,
    src = std.fetchurl {
      url = "mirror://openbsd/OpenSSH/portable/openssh-" .. version .. ".tar.gz",
      hash = "sha256-1E0oqDnqna+WnMaRUP3lmRCys5Nh2tgaO9bL0ZIY2xE=",
    },
    buildSystem = "autotools",
    patches = {
      std.path("dont_create_privsep_path.patch"),
      std.path("ssh-keysign-8.5.patch"),
    },
    postPatch = [[
substituteInPlace Makefile.in --replace-fail '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
]],
    nativeBuildInputs = { std.hostTool("autoreconfHook"), std.hostTool("pkg-config") },
    buildInputs = build_inputs,
    preConfigure = [[
unset LD
configureFlagsArray+=("--sbindir=$out/bin")
]],
    configureFlags = configure_flags,
    buildFlags = { "SSH_KEYSIGN=ssh-keysign" },
    installTargets = { "install-nokeys" },
    installFlags = { "sysconfdir=$(out)/etc/ssh" },
    postInstall = [[
cp contrib/ssh-copy-id $out/bin/
chmod +x $out/bin/ssh-copy-id
mkdir -p $out/share/man/man1
cp contrib/ssh-copy-id.1 $out/share/man/man1/
]],
    meta = {
      description = "Implementation of the SSH protocol",
      homepage = "https://www.openssh.com/",
      license = "BSD-2-Clause",
      mainProgram = "ssh",
    },
  }
end
