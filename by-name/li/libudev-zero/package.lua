local version = "1.0.5"

return std.package {
  pname = "libudev-zero",
  version = version,
  src = std.fetchFromGitHub {
    owner = "illiliti",
    repo = "libudev-zero",
    rev = version,
    hash = "sha256-kHTWoHxORizNF8614E0gfWeJgobDxqtoUpawQmEvtAQ=",
  },
  buildSystem = "make",
  buildInputs = { enewald.hwdata },
  dontBuild = true,
  preInstall = [[
for p in $buildInputs; do
  if [ -e "$p/share/hwdata/usb.ids" ]; then
    installFlagsArray+=("USB_IDS_PATH=$p/share/hwdata/usb.ids")
  fi
done
installFlagsArray+=("PREFIX=$out" "AR=${AR:-ar}")
]],
  meta = {
    description = "Daemonless replacement for libudev",
    homepage = "https://github.com/illiliti/libudev-zero",
    license = "ISC",
  },
}
