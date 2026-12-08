local version = "20260508-3.1"

return std.package {
  pname = "libedit",
  version = version,
  src = std.fetchurl {
    url = "https://thrysoee.dk/editline/libedit-" .. version .. ".tar.gz",
    hash = "sha256-kfQtZXHdjZL67dE0ETTOWrygxdC0s1KBQYbTPysRJy4=",
  },
  buildSystem = "autotools",
  nativeBuildInputs = { std.hostTool("autoreconfHook") },
  propagatedBuildInputs = { enewald.ncurses },
  meta = {
    description = "Port of the NetBSD Editline library (libedit)",
    homepage = "http://www.thrysoee.dk/editline/",
    license = "BSD-3-Clause",
  },
}
