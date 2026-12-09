-- Raw, ZRLE and tight-without-JPEG encodings: no TLS, JPEG, H.264 or GBM.
local version = "1.0.3"

return std.package {
  pname = "neatvnc",
  version = version,
  src = std.fetchFromGitHub {
    owner = "any1",
    repo = "neatvnc",
    rev = "v" .. version,
    hash = "sha256-yL15sr/Oi0CgXDQl4qPUL7vya3HWL+chRiwHsIQ2ADI=",
  },
  buildSystem = "meson",
  nativeBuildInputs = { std.hostTool("pkg-config") },
  buildInputs = { enewald.aml, enewald.pixman, enewald.zlib, enewald.libdrm },
  mesonFlags = {
    "-Djpeg=disabled",
    "-Dtls=disabled",
    "-Dnettle=disabled",
    "-Dgbm=disabled",
    "-Dh264=disabled",
    "-Dtests=false",
    "-Dexamples=false",
    "-Dbenchmarks=false",
  },
  meta = {
    description = "VNC server library",
    homepage = "https://github.com/any1/neatvnc",
    -- ISC; its bundled include/sys/queue.h (compiled in) is BSD-3-Clause
    license = { "ISC", "BSD-3-Clause" },
  },
}
