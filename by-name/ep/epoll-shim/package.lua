-- epoll(7) on top of kqueue: wayland, libinput and foot need it on FreeBSD.
local version = "0.0.20240608"

return function(platform)
  local cmake_flags = { "-DBUILD_TESTING=OFF" }
  if platform.cross ~= nil and platform.os == "freebsd" then
    -- a cross configure can't run the probe for this
    cmake_flags[#cmake_flags + 1] = "-DALLOWS_ONESHOT_TIMERS_WITH_TIMEOUT_ZERO=YES"
  end

  return std.package {
    pname = "epoll-shim",
    version = version,
    src = std.fetchFromGitHub {
      owner = "jiixyj",
      repo = "epoll-shim",
      rev = "v" .. version,
      hash = "sha256-PIVzVjXOECGv41KtAUmGzUiQ+4lVIyzGEOzVQQ1Pc54=",
    },
    buildSystem = "cmake",
    cmakeFlags = cmake_flags,
    preConfigure = [[
cmakeFlagsArray+=("-DCMAKE_INSTALL_PKGCONFIGDIR=$out/lib/pkgconfig")
]],
    -- fortify redefines the functions the shim interposes
    hardeningDisable = platform.os == "freebsd" and { "fortify" } or {},
    meta = {
      description = "Small epoll implementation using kqueue",
      homepage = "https://github.com/jiixyj/epoll-shim",
      -- MIT; the bundled sys/queue.h and sys/tree.h it compiles against are
      -- BSD-3-Clause and BSD-2-Clause
      license = { "MIT", "BSD-2-Clause", "BSD-3-Clause" },
    },
  }
end
