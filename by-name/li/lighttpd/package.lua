local version = "1.4.85"

return std.package {
  pname = "lighttpd",
  version = version,
  src = std.fetchurl {
    url = "https://download.lighttpd.net/lighttpd/releases-1.4.x/lighttpd-" .. version .. ".tar.xz",
    hash = "sha256-GN5Rs5O6xKaCeHnhp/83fBaeQUuuks0kUJHYD8JgHRM=",
  },
  buildSystem = "autotools",
  -- the build platform's C compiler, for the tools it builds and runs itself
  depsBuildBuild = { std.hostTool("cc") },
  nativeBuildInputs = { std.hostTool("autoreconfHook"), std.hostTool("pkg-config") },
  buildInputs = {
    enewald.pcre2, enewald.libxml2, enewald.zlib, enewald.bzip2,
    enewald.which, enewald.file, enewald.openssl,
  },
  configureFlags = { "--with-openssl" },
  postInstall = [[
mkdir -p "$out/share/lighttpd/doc/config"
cp -vr doc/config "$out/share/lighttpd/doc/"
rm "$out/share/lighttpd/doc/config/Makefile"*
rm "$out/share/lighttpd/doc/config/conf.d/Makefile"*
rm "$out/share/lighttpd/doc/config/vhosts.d/Makefile"*
]],
  meta = {
    description = "Lightweight high-performance web server",
    homepage = "http://www.lighttpd.net/",
    license = "BSD-3-Clause",
    mainProgram = "lighttpd",
  },
}
