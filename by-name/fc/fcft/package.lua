-- No SVG glyphs (the bundled nanosvg is Zlib-licensed and stays out) and no
-- text shaping (harfbuzz, utf8proc).
local freebsd = require("freebsd")

local version = "3.3.3"

return function(platform)
  local build_inputs = { nixpkgs.fontconfig, nixpkgs.freetype, enewald.pixman, enewald.tllist }
  if platform.os == "freebsd" then
    -- <threads.h> (C11 threads) is libstdthreads' on FreeBSD
    build_inputs[#build_inputs + 1] = freebsd.library("libstdthreads")
  end

  return std.package {
    pname = "fcft",
    version = version,
    src = std.fetchFromCodeberg {
      owner = "dnkl",
      repo = "fcft",
      rev = version,
      hash = "sha256-MkGlph9WpqH4daov5ZZPO2ua2mUbrsuo8Xk6GoKhoxg=",
    },
    buildSystem = "meson",
    depsBuildBuild = { std.hostTool("pkg-config") },
    nativeBuildInputs = { std.hostTool("pkg-config"), std.hostTool("python3") },
    buildInputs = build_inputs,
    mesonFlags = {
      "-Dsvg-backend=none",
      "-Dsystem-nanosvg=disabled",
      "-Dgrapheme-shaping=disabled",
      "-Drun-shaping=disabled",
      "-Ddocs=disabled",
      "-Dexamples=false",
      "-Dtest-text-shaping=false",
    },
    meta = {
      description = "Simple library for font loading and glyph rasterization",
      homepage = "https://codeberg.org/dnkl/fcft",
      -- MIT, plus tables generated from the Unicode Character Database
      -- (unicode/UnicodeData.txt, emoji-data.txt) compiled into the library
      license = { "MIT", "Unicode-3.0" },
    },
  }
end
