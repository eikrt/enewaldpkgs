local version = "710"

return std.package {
  pname = "less",
  version = version,
  src = std.fetchurl {
    url = "https://www.greenwoodsoftware.com/less/less-" .. version .. ".tar.gz",
    hash = "sha256-0QCPt43K4TI92rZkvLNSph8CKxsTG9gBhUjgIdl17Ho=",
  },
  buildSystem = "autotools",
  buildInputs = { enewald.ncurses, enewald.pcre2 },
  configureFlags = { "--sysconfdir=/etc", "--with-regex=pcre2" },
  enableParallelBuilding = true,
  meta = {
    description = "Terminal pager for text files and command output",
    homepage = "https://www.greenwoodsoftware.com/less/",
    license = "GPL-3.0-or-later",
    mainProgram = "less",
  },
}
