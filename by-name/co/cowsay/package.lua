local version = "3.8.4"

return std.package {
  pname = "cowsay",
  version = version,
  src = std.fetchFromGitHub {
    owner = "cowsay-org",
    repo = "cowsay",
    rev = "v" .. version,
    hash = "sha256-m3Rndw0rnTBLhs15KqokzIOWuYl6aoPqEu2MHWpXRCs=",
  },
  buildSystem = "make",
  nativeBuildInputs = { nixpkgs.makeWrapper },
  buildInputs = { nixpkgs.perl },
  makeFlags = { "prefix=$(out)" },
  postInstall = [[
wrapProgram $out/bin/cowsay \
  --suffix COWPATH : $out/share/cowsay/cows

rm $out/bin/cowthink
cat > $out/bin/cowthink << EOF
#!/usr/bin/env perl
\$0 = "cowthink";
\$ENV{COWPATH} = "\$ENV{COWPATH}" . (\$ENV{COWPATH} ? ":" : "") . "$out/share/cowsay/cows";
do "$out/bin/.cowsay-wrapped";
EOF
chmod +x $out/bin/cowthink
]],
  meta = {
    description = "Program which generates ASCII pictures of a cow with a message",
    homepage = "https://cowsay.diamonds",
    license = "GPL-3.0-only",
    mainProgram = "cowsay",
  },
}
