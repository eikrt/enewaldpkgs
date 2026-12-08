local version = "3.12"

return function(platform)
  local build_inputs = { enewald.pcre2 }
  if platform.os == "darwin" then
    build_inputs[#build_inputs + 1] = enewald.libiconv
  end

  return std.package {
    pname = "gnugrep",
    version = version,
    src = std.fetchurl {
      url = "mirror://gnu/grep/grep-" .. version .. ".tar.xz",
      hash = "sha256-JkmyfA6Q5jLq3NdXvgbG6aT0jZQd5R58D4P/dkCKB7k=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("updateAutotoolsGnuConfigScriptsHook") },
    buildInputs = build_inputs,
    doCheck = false,
    preConfigure = [[
export MKDIR_P="mkdir -p"
]],
    postInstall = [[
rm $out/bin/egrep $out/bin/fgrep
printf '#! /bin/sh\nexec %s/bin/grep -E "$@"\n' "$out" > $out/bin/egrep
printf '#! /bin/sh\nexec %s/bin/grep -F "$@"\n' "$out" > $out/bin/fgrep
chmod +x $out/bin/egrep $out/bin/fgrep
]],
    meta = {
      description = "GNU implementation of the Unix grep command",
      homepage = "https://www.gnu.org/software/grep/",
      license = "GPL-3.0-or-later",
      mainProgram = "grep",
    },
  }
end
