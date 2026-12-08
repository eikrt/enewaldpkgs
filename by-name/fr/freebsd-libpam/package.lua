local freebsd = require("freebsd")

return freebsd.component("lib/libpam/libpam", {
  pname = "freebsd-libpam",
  freebsd = {
    extraPaths = { "lib/libpam", "contrib/openpam", "lib/Makefile.inc", "contrib/pam_modules", "crypto/openssh" },
  },
  buildInputs = {
    enewald["freebsd-libradius"],
    enewald.openssl,
    enewald["freebsd-libutil"]:appendAttrs {
      env = { FREEBSD_PWD_MKDB = enewald["freebsd-pwd-mkdb"] },
    },
  },
  env = { MK_NIS = "no" },
  postPatch = [[
sed -i -E '/pam_(tacplus|krb5|ksu|ssh)/d' lib/libpam/modules/modules.inc
]],
  preBuild = [[
export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/lib/libpam/libpam -DOPENPAM_MODULES_DIRECTORY=\"$out/lib\""
]],
  postInstall = [[
flags=()
concatTo flags makeFlags makeFlagsArray
make "${flags[@]}" installconfig

export NIX_LDFLAGS="$NIX_LDFLAGS -L$out/lib"
modules="$BSDSRCDIR/lib/libpam/modules"
make -C "$modules" "${flags[@]}"
make -C "$modules" "${flags[@]}" install
make -C "$modules" "${flags[@]}" installconfig
]],
})
