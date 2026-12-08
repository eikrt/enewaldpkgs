local version = "9.11"

return function(platform)
  local is_cross = platform.cross ~= nil
  local build_inputs = { enewald.gmp }
  if platform.os == "linux" then
    build_inputs[#build_inputs + 1] = enewald.acl
    build_inputs[#build_inputs + 1] = enewald.attr
  end
  if platform.os == "darwin" then
    build_inputs[#build_inputs + 1] = enewald.libiconv
  end

  local configure_flags = {
    "--with-packager=https://enewald.org",
    "--enable-install-program=arch,kill,uptime",
    "--enable-single-binary=symlinks",
  }
  if platform.os == "darwin" then
    configure_flags[#configure_flags + 1] = "--disable-nls"
  end
  if platform.os == "linux" then
    configure_flags[#configure_flags + 1] = "gl_cv_have_proc_uptime=yes"
    if is_cross then
      configure_flags[#configure_flags + 1] = "fu_cv_sys_stat_statfs2_bsize=yes"
    end
  end

  local env = {
    NIX_CFLAGS_COMPILE = "-Wno-error=format-security",
  }
  if is_cross then
    env.PERL = "missing"
  end

  return std.package {
    pname = "coreutils",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/coreutils/coreutils-" .. version .. ".tar.xz",
      hash = "sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=",
    },
    buildSystem = "autotools",
    patches = {
      std.path("CVE-2026-56391.patch"),
      std.path("CVE-2026-56392.patch"),
    },
    nativeBuildInputs = { std.hostTool("perl"), std.hostTool("xz") },
    buildInputs = build_inputs,
    hardeningDisable = { "trivialautovarinit" },
    configureFlags = configure_flags,
    env = env,
    preInstall = is_cross and [[
sed -i Makefile -e "s|^INSTALL =.*|INSTALL = $(type -P install) -c|"
]] or nil,
    postInstall = [[
rm -rf "$out/share"
]],
    meta = {
      description = "GNU Core Utilities",
      homepage = "https://www.gnu.org/software/coreutils/",
      license = "GPL-3.0-or-later",
    },
  }
end
