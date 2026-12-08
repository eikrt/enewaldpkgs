local version = "5.48"

return function(platform)
  local is_cross = platform.cross ~= nil
  local native_inputs = { std.hostTool("updateAutotoolsGnuConfigScriptsHook") }
  if is_cross then
    native_inputs[#native_inputs + 1] = std.forBuild(function() return enewald.file end)
  end

  return std.package {
    pname = "file",
    version = version,
    src = std.fetchurl {
      url = "https://astron.com/pub/file/file-" .. version .. ".tar.gz",
      hash = "sha256-7RRlaIOyOjZLQFfAVZXZMlLam8Rz0wEGUZUZ0NoUEoM=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = native_inputs,
    buildInputs = { enewald.zlib },
    postPatch = [[
substituteInPlace src/landlock.c --replace-fail \
  "LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR" \
  "LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR | LANDLOCK_ACCESS_FS_EXECUTE"
]],
    preBuild = is_cross and [[
makeFlagsArray+=("FILE_COMPILE=$(type -P file)")
]] or nil,
    enableParallelBuilding = true,
    doCheck = not is_cross,
    meta = {
      description = "Program that shows the type of files",
      homepage = "https://darwinsys.com/file",
      license = "BSD-2-Clause",
      mainProgram = "file",
    },
  }
end
