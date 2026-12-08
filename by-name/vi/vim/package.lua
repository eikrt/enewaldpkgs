local version = "9.2.1001"

return function(platform)
  local is_cross = platform.cross ~= nil
  local configure_flags = {
    "--enable-multibyte",
    "--enable-nls",
  }
  if is_cross then
    local cross_flags = {
      "vim_cv_toupper_broken=no",
      "--with-tlib=ncurses",
      "vim_cv_terminfo=yes",
      "vim_cv_tgetent=zero",
      "vim_cv_tty_group=tty",
      "vim_cv_tty_mode=0660",
      "vim_cv_getcwd_broken=no",
      "vim_cv_stat_ignores_slash=yes",
      "vim_cv_memmove_handles_overlap=yes",
    }
    for i = 1, #cross_flags do
      configure_flags[#configure_flags + 1] = cross_flags[i]
    end
    if platform.os == "freebsd" then
      configure_flags[#configure_flags + 1] = "vim_cv_timer_create=no"
      configure_flags[#configure_flags + 1] = "vim_cv_timer_create_with_lrt=yes"
    else
      configure_flags[#configure_flags + 1] = "vim_cv_timer_create=yes"
    end
  end

  return std.package {
    pname = "vim",
    version = version,
    src = std.fetchFromGitHub {
      owner = "vim",
      repo = "vim",
      rev = "v" .. version,
      hash = "sha256-dV1rqGt10gNb2jBABfaLQ5Noqt8hb0WcCBBSChDfAFA=",
    },
    buildSystem = "autotools",
    enableParallelInstalling = false,
    hardeningDisable = { "strictflexarrays1" },
    nativeBuildInputs = { nixpkgs.gettext, nixpkgs["pkg-config"] },
    buildInputs = { enewald.ncurses, enewald.bash, enewald.gawk },
    postPatch = [[
substituteInPlace runtime/ftplugin/man.vim --replace "/usr/bin/man " "man "
]],
    preConfigure = [[
export HOST_PATH
substituteInPlace src/which.sh --replace '$PATH' '$HOST_PATH'
]],
    configureFlags = configure_flags,
    postInstall = [[
ln -s $out/bin/vim $out/bin/vi
]],
    meta = {
      description = "Most popular clone of the VI editor",
      homepage = "https://www.vim.org",
      license = "Vim",
      mainProgram = "vim",
    },
  }
end
