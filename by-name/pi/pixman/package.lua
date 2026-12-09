local version = "0.46.4"

return std.package {
  pname = "pixman",
  version = version,
  src = std.fetchurl {
    url = "https://cairographics.org/releases/pixman-" .. version .. ".tar.gz",
    hash = "sha256-0JxE68O9W+5wIcefki/o+y+1f3Mg9V6X/5kU0jRqWRw=",
  },
  buildSystem = "meson",
  nativeBuildInputs = { std.hostTool("pkg-config") },
  -- "enabled" (nixpkgs' default) would demand every CPU's SIMD code:
  -- probe them instead, as nixpkgs does
  env = { mesonAutoFeatures = "auto" },
  mesonFlags = {
    "-Dopenmp=disabled",
    "-Dgtk=disabled",
    "-Dlibpng=disabled",
    "-Dtests=disabled",
    "-Ddemos=disabled",
  },
  meta = {
    description = "Low-level library for pixel manipulation",
    homepage = "https://pixman.org",
    -- COPYING's MIT notice, and about 40 library files under the
    -- historical "distribute, and sell" permission notice
    license = { "MIT", "HPND-sell-variant" },
  },
}
