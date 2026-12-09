local version = "0.9.3"

return std.package {
  pname = "seatd",
  version = version,
  -- the GitHub mirror of git.sr.ht/~kennylevinsen/seatd: the same tree (NAR
  -- hash) as nixpkgs' fetchFromSourcehut
  src = std.fetchFromGitHub {
    owner = "kennylevinsen",
    repo = "seatd",
    rev = version,
    hash = "sha256-a3L/iFDeFnMGNzC46wXREmSPE+ZX1zUEPnjKPL0bT/A=",
  },
  buildSystem = "meson",
  depsBuildBuild = { std.hostTool("pkg-config") },
  nativeBuildInputs = { std.hostTool("pkg-config") },
  mesonFlags = {
    "-Dlibseat-logind=disabled",
    "-Dlibseat-seatd=enabled",
    "-Dlibseat-builtin=enabled",
    "-Dserver=enabled",
    "-Dexamples=disabled",
    "-Dman-pages=disabled",
  },
  meta = {
    description = "Minimal seat management daemon and universal seat management library",
    homepage = "https://sr.ht/~kennylevinsen/seatd/",
    license = "MIT",
    mainProgram = "seatd",
  },
}
