local base_version = "5.3"
local version = "5.3p15"

local upstream_patches = {
  { "001", "sha256-H2CENDZK+GubRciw6j+zsWX7gw0naX5s38esF97jKH8=" },
  { "002", "sha256-44VUigATB2XseTilb73KUkR6tB+ryVol8ZreUn4oIAE=" },
  { "003", "sha256-8kXZx9w/WiDYS1PSSTNHR5QJNvCdyX4dy4n8OrN9YO0=" },
  { "004", "sha256-lZHSRQRVKfMvCBL5QYC52c6QI/WnZcA5uFLl38mXR9A=" },
  { "005", "sha256-zKHvUtu/QzvJjjMmm2SyyBQCjv4lOL4eLJo3fakLyZ0=" },
  { "006", "sha256-KRGa3e/tjv+Rrjf9UYIsMXgO4w1KKDdulgAnBsmV/xA=" },
  { "007", "sha256-wJdrv/+hRTx8/dYgWPIGoxhWj/LWkPXU+gSHk/o+spk=" },
  { "008", "sha256-CXzXI8v7iQdnSsMiFAY6P9hSgmV+xbTlRNLA9xllP7Q=" },
  { "009", "sha256-7uMP54pLDLL+IOAQ4AMIiZz8YT4HdOuzyFV6FVLyT4w=" },
  { "010", "sha256-z3bxzOLqMAwYv/nwAtIfKAzJMazRfChRgRC5P+bnJWk=" },
  { "011", "sha256-Apjfj16iox075D7X0mnFs8fDQt1bVwvqf2TWbcu+dTE=" },
  { "012", "sha256-1xN5s5vrrtrxI0FEFOd/tFigpDua0xFllMbffKZ1RXM=" },
  { "013", "sha256-BC+c2pZ+JL9CEZRGl0Qek9Bv9CtLmYYpqYobJJJ58gA=" },
  { "014", "sha256-vUNgtAHThQfjWHg9ythTapnGeJ8NOlvQz7jEo0FEaWw=" },
  { "015", "sha256-Vbec7uL8J/Z2fu1pfpOafrL+KijAFVa9dfGNWBAU9G4=" },
}

return function(platform)
  local is_cross = platform.cross ~= nil
  local patches = {}
  for i = 1, #upstream_patches do
    local p = upstream_patches[i]
    patches[#patches + 1] = std.fetchurl {
      url = "mirror://gnu/bash/bash-5.3-patches/bash53-" .. p[1],
      hash = p[2],
    }
  end
  patches[#patches + 1] = std.path("pgrp-pipe-5.patch")

  local configure_flags = {
    "--without-bash-malloc",
    "--with-installed-readline",
  }
  if is_cross then
    configure_flags[#configure_flags + 1] = "bash_cv_job_control_missing=nomissing"
    configure_flags[#configure_flags + 1] = "bash_cv_sys_named_pipes=nomissing"
    configure_flags[#configure_flags + 1] = "bash_cv_getcwd_malloc=yes"
    configure_flags[#configure_flags + 1] = "bash_cv_getenv_redef=yes"
  end
  if platform.os == "freebsd" then
    configure_flags[#configure_flags + 1] = "bash_cv_dev_fd=absent"
  end

  local cflags = '-DSYS_BASHRC="/etc/bashrc" -DSYS_BASH_LOGOUT="/etc/bash_logout" -DDEFAULT_PATH_VALUE="/no-such-path" -DSTANDARD_UTILS_PATH="/no-such-path" -DNON_INTERACTIVE_LOGIN_SHELLS -DSSH_SOURCE_BASHRC'
  if platform.os == "freebsd" or platform.os == "darwin" then
    cflags = cflags .. " -std=c23"
  end

  local native_inputs = {
    nixpkgs.updateAutotoolsGnuConfigScriptsHook,
    nixpkgs.bison,
  }
  if platform.os == "darwin" then
    native_inputs[#native_inputs + 1] = nixpkgs.stdenv.cc.bintools
  end

  return std.package {
    pname = "bash-interactive",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/bash/bash-" .. base_version .. ".tar.gz",
      hash = "sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=",
    },
    buildSystem = "autotools",
    patchFlags = { "-p0" },
    patches = patches,
    hardeningDisable = { "format" },
    depsBuildBuild = { nixpkgs.stdenv.cc },
    nativeBuildInputs = native_inputs,
    buildInputs = { enewald.readline },
    env = { NIX_CFLAGS_COMPILE = cflags },
    preConfigure = [[
export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -DDEFAULT_LOADABLE_BUILTINS_PATH=\"$out/lib/bash:.\""
]],
    configureFlags = configure_flags,
    enableParallelBuilding = true,
    doCheck = false,
    postInstall = [[
ln -s bash "$out/bin/sh"
rm -f "$out/lib/bash/Makefile.inc"
]],
    postFixup = [[
substituteInPlace "$out/bin/bashbug" --replace '#!/bin/sh' "#!$out/bin/bash"
]],
    meta = {
      description = "GNU Bourne-Again Shell, the de facto standard shell on Linux (for interactive use)",
      homepage = "https://www.gnu.org/software/bash/",
      license = "GPL-3.0-or-later",
      mainProgram = "bash",
    },
  }
end
