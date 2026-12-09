-- The enewaldOS headless Sway session: Sway with one virtual output (pixman,
-- no GPU, no input devices), exported over VNC by wayvnc. This is what works
-- in the QEMU VM, which has no KMS device on FreeBSD (see enewald's sway.md).
--
--   bin/enewald-sway-session [address [port]]   run as the desktop user (a
--                                               supervised service); VNC on
--                                               127.0.0.1:5900 by default
--   etc/sway/config        Sway's own default config, then the headless output,
--                          wayvnc and ~/.config/sway/config.d/*
--   etc/fonts/fonts.conf   DejaVu as monospace/sans/serif (fontconfig in the
--                          image has no /etc/fonts)
--   libexec/enewald-wayvnc keeps wayvnc running while the session lives
--
-- sway, wayvnc, foot and wmenu come from the system's packages (PATH).
local version = "1"

return std.package {
  pname = "enewald-sway-session",
  version = version,
  -- Text files only, written below. std.package wants a fetched source, so
  -- this is Sway's (the same as enewald.sway's), left unpacked.
  src = std.fetchFromGitHub {
    owner = "swaywm",
    repo = "sway",
    rev = "1.12",
    hash = "sha256-OcF7jOOHhFPhM5APn5riy8S5jsEr9jALCVh9nBtD7Nk=",
  },
  buildSystem = "custom",
  dontConfigure = true,
  dontBuild = true,
  -- /bin/sh is FreeBSD's own on enewaldOS: keep the scripts' shebangs
  env = { dontUnpack = "1", dontPatchShebangs = "1" },
  buildInputs = { enewald.sway, nixpkgs.dejavu_fonts },
  installPhase = [==[
runHook preInstall
sway= fonts=
for p in $buildInputs; do
  [ -f "$p/etc/sway/config" ] && sway=$p
  [ -d "$p/share/fonts/truetype" ] && fonts=$p/share/fonts
done
[ -n "$sway" ] && [ -n "$fonts" ] || { echo "sway or fonts not found in buildInputs" >&2; exit 1; }
mkdir -p $out/bin $out/libexec $out/etc/sway $out/etc/fonts

cat > $out/bin/enewald-sway-session <<'EOF'
#!/bin/sh
# Headless Sway, exported over VNC: enewald-sway-session [address [port]]
set -eu
ENEWALD_VNC_ADDRESS=${1:-${ENEWALD_VNC_ADDRESS:-127.0.0.1}}
ENEWALD_VNC_PORT=${2:-${ENEWALD_VNC_PORT:-5900}}
export ENEWALD_VNC_ADDRESS ENEWALD_VNC_PORT
: "${HOME:?HOME must be set}"
uid=$(id -u)
XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/tmp/xdg-runtime-$uid}
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"
set -- $(ls -nd "$XDG_RUNTIME_DIR")
[ "$3" = "$uid" ] || { echo "enewald-sway-session: $XDG_RUNTIME_DIR belongs to uid $3" >&2; exit 1; }
export XDG_RUNTIME_DIR XDG_SESSION_TYPE=wayland XDG_CURRENT_DESKTOP=sway
export WLR_BACKENDS=headless WLR_HEADLESS_OUTPUTS=1 WLR_RENDERER=pixman WLR_LIBINPUT_NO_DEVICES=1
export FONTCONFIG_FILE=@out@/etc/fonts/fonts.conf
exec sway -c @out@/etc/sway/config
EOF

cat > $out/libexec/enewald-wayvnc <<'EOF'
#!/bin/sh
# Run from the session's sway config, so WAYLAND_DISPLAY is set. Restarts
# wayvnc until the compositor's socket is gone.
while [ -S "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" ]; do
  wayvnc "${ENEWALD_VNC_ADDRESS:-127.0.0.1}" "${ENEWALD_VNC_PORT:-5900}" || :
  sleep 1
done
EOF

cat > $out/etc/sway/config <<'EOF'
# enewaldOS headless session: Sway's default config (Mod4; $term foot,
# $menu wmenu-run), then the virtual output and the VNC server. Add your
# own settings in ~/.config/sway/config.d/.
include @sway@/etc/sway/config
output HEADLESS-1 resolution 1920x1080 bg #2e3440 solid_color
exec @out@/libexec/enewald-wayvnc
include $HOME/.config/sway/config.d/*
EOF

cat > $out/etc/fonts/fonts.conf <<'EOF'
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <dir>@fonts@</dir>
  <dir prefix="xdg">fonts</dir>
  <cachedir prefix="xdg">fontconfig</cachedir>
  <alias><family>monospace</family><prefer><family>DejaVu Sans Mono</family></prefer></alias>
  <alias><family>sans-serif</family><prefer><family>DejaVu Sans</family></prefer></alias>
  <alias><family>serif</family><prefer><family>DejaVu Serif</family></prefer></alias>
</fontconfig>
EOF

for f in bin/enewald-sway-session libexec/enewald-wayvnc etc/sway/config etc/fonts/fonts.conf; do
  substituteInPlace $out/$f --replace-quiet @out@ "$out" --replace-quiet @sway@ "$sway" --replace-quiet @fonts@ "$fonts"
done
chmod 555 $out/bin/enewald-sway-session $out/libexec/enewald-wayvnc
runHook postInstall
]==],
  meta = {
    description = "Headless Sway session exported over VNC, for enewaldOS",
    homepage = "https://swaywm.org",
    -- these files (Enewald); the fonts (DejaVu) and Sway are their own
    -- packages, with their own licenses
    license = "MIT",
    mainProgram = "enewald-sway-session",
  },
}
