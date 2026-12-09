local version = "1.13.6"

return std.package {
  pname = "libevdev",
  version = version,
  src = std.fetchurl {
    url = "https://www.freedesktop.org/software/libevdev/libevdev-" .. version .. ".tar.xz",
    hash = "sha256-c/IV7MvYIz9BRzesBryiaH5nxEuX0tdXYJGqlxhVERA=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = {
    std.hostTool("pkg-config"),
    std.hostTool("python3"),
    std.hostTool("updateAutotoolsGnuConfigScriptsHook"),
  },
  configureFlags = { "--disable-static" },
  meta = {
    description = "Wrapper library for evdev devices",
    homepage = "https://www.freedesktop.org/software/libevdev/doc/latest/index.html",
    -- the bundled kernel input headers are GPL-2.0 WITH Linux-syscall-note,
    -- which leaves programs using them alone
    license = "MIT",
  },
}
