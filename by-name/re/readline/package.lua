local branch = "8.3"
local version = "8.3p3"

return function(platform)
  return std.package {
    pname = "readline",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/readline/readline-" .. branch .. ".tar.gz",
      hash = "sha256-/lODIERngozUle6NHTwDen66E4nCK8agQfYnl2+QYcw=",
    },
    buildSystem = "autotools",
    patchFlags = { "-p0" },
    patches = {
      std.path("link-against-ncurses.patch"),
      std.path("no-arch_only-8.2.patch"),
      std.fetchurl {
        url = "mirror://gnu/readline/readline-8.3-patches/readline83-001",
        hash = "sha256-IfCgMQbb5pczfNJccOsO26or221ZW0X4MoXN01ushN4=",
      },
      std.fetchurl {
        url = "mirror://gnu/readline/readline-8.3-patches/readline83-002",
        hash = "sha256-4nNkOWup9t6/fLqvGmaeKyhUJBrgf37KdMqKi6DJdHI=",
      },
      std.fetchurl {
        url = "mirror://gnu/readline/readline-8.3-patches/readline83-003",
        hash = "sha256-ct7hNgHOOPZ0brFSOZmafFb44f9eseyBU6HyE+Ss2yk=",
      },
    },
    nativeBuildInputs = { nixpkgs.updateAutotoolsGnuConfigScriptsHook },
    propagatedBuildInputs = { enewald.ncurses },
    postInstall = platform.os == "openbsd" and [[
ln -s $out/lib/libhistory.so* $out/lib/libhistory.so
ln -s $out/lib/libreadline.so* $out/lib/libreadline.so
]] or nil,
    meta = {
      description = "Library for interactive line editing",
      homepage = "https://savannah.gnu.org/projects/readline/",
      license = "GPL-3.0-or-later",
    },
  }
end
