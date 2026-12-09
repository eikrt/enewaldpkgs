local version = "0.18"

return std.package {
  pname = "json-c",
  version = version,
  src = std.fetchFromGitHub {
    owner = "json-c",
    repo = "json-c",
    tag = "json-c-0.18-20240915",
    hash = "sha256-UyMXr8Vc6kDOx1/lD2YKPiHdaTotXAF9ak0yQuwrSUA=",
  },
  buildSystem = "cmake",
  cmakeFlags = { "-DBUILD_APPS=OFF" },
  meta = {
    description = "JSON implementation in C",
    homepage = "https://github.com/json-c/json-c/wiki",
    license = "MIT",
  },
}
