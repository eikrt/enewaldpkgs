local version = "1.0.0"

return std.package {
  pname = "aml",
  version = version,
  src = std.fetchFromGitHub {
    owner = "any1",
    repo = "aml",
    tag = "v" .. version,
    hash = "sha256-10gm6YphZrpLShj3NUj/AG24dSVLZAZbbnXr7GiF4DI=",
  },
  buildSystem = "meson",
  nativeBuildInputs = { std.hostTool("pkg-config") },
  mesonFlags = { "-Dexamples=false" },
  meta = {
    description = "Another main loop (epoll or kqueue)",
    homepage = "https://github.com/any1/aml",
    -- ISC; its bundled include/sys/queue.h (compiled in) is BSD-3-Clause
    license = { "ISC", "BSD-3-Clause" },
  },
}
