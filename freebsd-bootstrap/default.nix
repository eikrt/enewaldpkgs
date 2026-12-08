{
  lib,
  stdenv,
  buildPackages,
  writeText,
  makeSetupHook,
  freebsd,
}:
let
  sourceData = builtins.fromJSON (builtins.readFile ./source.json);
  versionData = sourceData.version;
in
freebsd.overrideScope (self: previous:
  let
    inherit (previous) buildFreebsd;
  in
  lib.packagesFromDirectoryRecursive {
    callPackage = self.callPackage;
    directory = ./components;
  }
  // {
    inherit sourceData versionData;
    patchesRoot = ./patches;
    bsdSetupHook = makeSetupHook {
      name = "bsd-setup-hook";
      meta.license = lib.licenses.mit;
    } ./setup-hook.sh;
    freebsd-lib = import ./lib {
      inherit lib writeText;
      version = "${toString versionData.major}.${toString versionData.minor}.${toString versionData.patch}";
    };

    # Resolve build tools through the build-platform splice. In particular,
    # xinstall's bootstrap uses the host libc and a separate static libmd.
    compat = self.callPackage ./components/compat/package.nix {
      inherit stdenv;
      inherit (buildFreebsd) makeMinimal;
    };
    csu = self.callPackage ./components/csu.nix {
      inherit (buildFreebsd) makeMinimal install gencat;
      inherit (self) include;
    };
    include = self.callPackage ./components/include/package.nix { inherit (buildFreebsd) rpcgen mtree; };
    install = self.callPackage ./components/install.nix {
      inherit (buildFreebsd) makeMinimal;
      inherit (self) libmd libnetbsd;
    };
    libcMinimal = self.callPackage ./components/libcMinimal.nix {
      inherit (buildFreebsd) rpcgen gencat;
      inherit (buildPackages) flex byacc;
    };
    libc = self.callPackage ./components/libc/package.nix { inherit (self) libcMinimal librpcsvc libelf; };
    librpcsvc = self.callPackage ./components/librpcsvc.nix { inherit (buildFreebsd) rpcgen; };
    i18n = self.callPackage ./components/i18n.nix { inherit (buildFreebsd) mkcsmapper mkesdb; };
    libelf = self.callPackage ./components/libelf.nix { inherit (buildPackages) m4; };
    rtld-elf = self.callPackage ./components/rtld-elf.nix {
      inherit (buildFreebsd) rpcgen;
      inherit (buildPackages) flex byacc;
    };
    libnetbsd = self.callPackage ./components/libnetbsd/package.nix { inherit (buildFreebsd) makeMinimal; };
    libmd = self.callPackage ./components/libmd.nix { inherit (buildFreebsd) makeMinimal; };
    mkDerivation = self.callPackage ./components/mkDerivation.nix {
      inherit stdenv;
      inherit (buildFreebsd) freebsdSetupHook makeMinimal install tsort lorder;
    };
    makeMinimal = self.callPackage ./components/makeMinimal.nix { inherit (self) make; };
    mtree = self.callPackage ./components/mtree.nix { inherit (self) libnetbsd libmd; };
    tsort = self.callPackage ./components/tsort.nix { inherit (buildFreebsd) makeMinimal install; };
  })
