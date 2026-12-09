local version = "1.1.0"

return std.package {
  pname = "tllist",
  version = version,
  src = std.fetchFromCodeberg {
    owner = "dnkl",
    repo = "tllist",
    rev = version,
    hash = "sha256-4WW0jGavdFO3LX9wtMPzz3Z1APCPgUQOktpmwAM0SQw=",
  },
  buildSystem = "meson",
  meta = {
    description = "Typed linked list for C (a header)",
    homepage = "https://codeberg.org/dnkl/tllist",
    license = "MIT",
  },
}
