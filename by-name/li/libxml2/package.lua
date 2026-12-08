local version = "2.15.4"

return function(platform)
  local is_cross = platform.cross ~= nil
  local prop_inputs = {}
  local pre_configure = nil
  local pre_check = nil
  if platform.os == "darwin" then
    prop_inputs = { enewald.libiconv }
    pre_configure = "MACOSX_DEPLOYMENT_TARGET=10.16"
    pre_check = [[
export DYLD_LIBRARY_PATH="$PWD/.libs:${DYLD_LIBRARY_PATH:-}"
]]
  end

  return std.package {
    pname = "libxml2",
    version = version,
    src = std.fetchFromGitLab {
      domain = "gitlab.gnome.org",
      owner = "GNOME",
      repo = "libxml2",
      tag = "v" .. version,
      hash = "sha256-NHk5HIGBRmWwRbX2JMBmMDiIDdee2atZEfhz3QTgcOo=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = {
      std.hostTool("pkg-config"),
      std.hostTool("autoreconfHook"),
    },
    propagatedBuildInputs = prop_inputs,
    configureFlags = {
      "--disable-static",
      "--enable-shared",
      "--without-icu",
      "--without-python",
      "--without-http",
      "--without-zlib",
      "--without-docs",
    },
    preConfigure = pre_configure,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    preCheck = pre_check,
    meta = {
      description = "XML parsing library for C",
      homepage = "https://gitlab.gnome.org/GNOME/libxml2",
      license = "MIT",
      mainProgram = "xmllint",
    },
  }
end
