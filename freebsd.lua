local version = "15.0.0"
local source = std.fetchFromGitHub {
  owner = "freebsd",
  repo = "freebsd-src",
  rev = "7aedc8de6446ad5a10d553b926423c689f0a3363",
  hash = "sha256-rr/NWV+oIidsYy4e/zW3Kqtyryt1YdCV2MBarfLJYOM=",
}

local make = [[
target="$($CC -dumpmachine)"
machine_arch="${target%%-*}"
case "$machine_arch" in
  aarch64) machine=arm64 ;;
  x86_64) machine=amd64; machine_arch=amd64 ;;
  riscv64) machine=riscv ;;
  *) machine="$machine_arch" ;;
esac
freebsdMake() {
  local component="$1"
  shift
  bmake -C "$freebsd_source/$component" -m "$src/share/mk" -j "$NIX_BUILD_CORES" \
    "SRCTOP=$freebsd_source" "MACHINE=$machine" "MACHINE_ARCH=$machine_arch" \
    "CC=$CC" "CXX=$CXX" "CPP=$CPP" "AR=$AR" "LD=$LD" "NM=$NM" \
    EXTERNAL_TOOLCHAIN=yes MK_AUTO_OBJ=no MK_TESTS=no MK_DEBUG_FILES=no \
    __MAKE_CONF=/dev/null SRCCONF=/dev/null LIBC= "$@"
}
]]

local function tool(name)
  -- The installed seed may predate the local bootstrap scope.
  if std.freebsdBootstrap then return std.freebsdBootstrap(name) end
  if name == "makeMinimal" then return nixpkgs.bmake end
  return nixpkgs.freebsd[name]
end

local function hostTool(name)
  if std.hostTool then return std.hostTool(name) end
  if name == "cc" then return nixpkgs.stdenv.cc end
  return nixpkgs[name]
end

local function package(recipe)
  recipe.version = version
  recipe.src = source
  recipe.buildSystem = "custom"
  recipe.dontConfigure = true
  recipe.env = recipe.env or {}
  recipe.env.dontUnpack = "1"
  recipe.nativeBuildInputs = recipe.nativeBuildInputs or {}
  recipe.nativeBuildInputs[#recipe.nativeBuildInputs + 1] = tool("makeMinimal")
  return std.package(recipe)
end

-- Build a standalone program with FreeBSD's share/mk and an external sysroot.
local function program(component, recipe, man_section)
  recipe.env = recipe.env or {}
  recipe.env.FREEBSD_COMPONENT = component
  if man_section then
    recipe.env.FREEBSD_PROGRAM = recipe.meta.mainProgram
    recipe.env.FREEBSD_MAN_SECTION = man_section
    recipe.installPhase = [[
runHook preInstall
install -Dm755 "$MAKEOBJDIR/$FREEBSD_PROGRAM" "$out/bin/$FREEBSD_PROGRAM"
manual="$FREEBSD_PROGRAM.$FREEBSD_MAN_SECTION"
install -Dm644 "$src/$FREEBSD_COMPONENT/$manual" "$out/share/man/man$FREEBSD_MAN_SECTION/$manual"
runHook postInstall
]]
  end
  recipe.buildPhase = [[
runHook preBuild
export MAKEOBJDIR="$NIX_BUILD_TOP/obj"
mkdir -p "$MAKEOBJDIR"
freebsd_source="$src"
]] .. make .. [[
flags=()
concatTo flags makeFlags makeFlagsArray buildFlags buildFlagsArray
freebsdMake "$FREEBSD_COMPONENT" "${flags[@]}" all
runHook postBuild
]]
  return package(recipe)
end

local function component(path, recipe, man_section)
  if man_section and not std.freebsdProgram then
    local aliases = recipe.freebsd and recipe.freebsd.aliases
    if aliases and #aliases > 0 then
      local lines = {}
      local prog = recipe.meta.mainProgram
      for _, alias in ipairs(aliases) do
        lines[#lines + 1] = string.format('ln -s %s "$out/bin/%s"', prog, alias)
        lines[#lines + 1] = string.format(
          'ln -s %s.%s "$out/share/man/man%s/%s.%s"', prog, man_section, man_section, alias, man_section
        )
      end
      recipe.postInstall = (recipe.postInstall or "") .. table.concat(lines, "\n") .. "\n"
    end
    recipe.freebsd = nil
    return program(path, recipe, man_section)
  end
  recipe.version = version
  recipe.src = source
  recipe.freebsd = recipe.freebsd or {}
  recipe.freebsd.component = path
  recipe.env = recipe.env or {}
  recipe.env.MK_TESTS = "no"
  if man_section then return std.freebsdProgram(recipe, man_section) end
  return std.freebsdComponent(recipe)
end

local function library(name)
  -- Installed images can still ship an enewald seed that predates BSD recipes.
  if std.freebsdComponent then return enewald["freebsd-" .. name] end
  return nixpkgs.freebsd[name]
end

return {
  version = version, source = source, package = package, program = program,
  make = make, component = component, library = library, tool = tool, hostTool = hostTool,
}
