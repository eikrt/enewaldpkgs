local version = "2.55.0"

return function(platform)
  local is_cross = platform.cross ~= nil
  local build_inputs = {
    enewald.curl,
    enewald.openssl,
    enewald["zlib-ng"],
    enewald.expat,
    enewald.bash,
  }
  if platform.os == "freebsd" or platform.os == "darwin" then
    build_inputs[#build_inputs + 1] = enewald.libiconv
  end

  local configure_flags = {}
  if is_cross then
    configure_flags = {
      "ac_cv_fread_reads_directories=yes",
      "ac_cv_snprintf_returns_bogus=no",
      "ac_cv_iconv_omits_bom=no",
    }
  end

  local make_flags = {
    "prefix=$(out)",
    "ZLIB_NG=1",
    "NO_PERL=1",
    "NO_PYTHON=1",
    "NO_TCLTK=1",
    "NO_RUST=YesPlease",
  }
  if platform.os == "darwin" then
    make_flags[#make_flags + 1] = "NO_APPLE_COMMON_CRYPTO=1"
  else
    make_flags[#make_flags + 1] = "sysconfdir=/etc"
  end

  local env = {}
  if platform.os == "freebsd" then
    env.NIX_LDFLAGS = "-lthr"
  end

  return std.package {
    pname = "git",
    version = version,
    src = std.fetchurl {
      url = "https://www.kernel.org/pub/software/scm/git/git-" .. version .. ".tar.xz",
      hash = "sha256-RX/bBNyHKOAH1GiGleaRLm9oByeSDypAvxHqzBdQU1c=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = {
      nixpkgs["deterministic-host-uname"],
      nixpkgs.gettext,
      nixpkgs.perl,
      nixpkgs.makeWrapper,
      nixpkgs["pkg-config"],
    },
    buildInputs = build_inputs,
    env = env,
    preConfigure = [[
curl_cfg="$(PATH="$HOST_PATH:$PATH" type -P curl-config)"
curl_wrapper="$TMPDIR/curl-config"
printf '#!%s\nexec %s %s "$@"\n' "$SHELL" "$SHELL" "$curl_cfg" > "$curl_wrapper"
chmod +x "$curl_wrapper"
configureFlagsArray+=("ac_cv_prog_CURL_CONFIG=$curl_wrapper")
makeFlagsArray+=("CURL_CONFIG=$curl_wrapper")
]],
    configureFlags = configure_flags,
    makeFlags = make_flags,
    installFlags = { "NO_INSTALL_HARDLINKS=1" },
    postInstall = [[
ln -sf $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
]],
    meta = {
      description = "Distributed version control system (minimal)",
      homepage = "https://git-scm.com/",
      license = "GPL-2.0-only",
      mainProgram = "git",
    },
  }
end
