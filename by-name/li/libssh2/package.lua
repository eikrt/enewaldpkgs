local version = "1.11.1"

return std.package {
  pname = "libssh2",
  version = version,
  src = std.fetchurl {
    url = "https://www.libssh2.org/download/libssh2-" .. version .. ".tar.gz",
    hash = "sha256-2ex2y+NNuY7sNTn+LImdJrDIN8s+tGalaw8QnKv2WPc=",
  },
  buildSystem = "autotools",
  patches = {
    std.path("CVE-2026-7598.patch"),
    std.fetchurl {
      name = "CVE-2025-15661.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/1d4906e6ebe85a9da2931ba33677ead96a61f07f/debian/patches/CVE-2025-15661.patch",
      hash = "sha256-Rz6i/881CbObUDcZbcPlgVPaKizSp6ZRTdmJNJ9HLHE=",
    },
    std.fetchurl {
      name = "CVE-2026-55199.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/1d4906e6ebe85a9da2931ba33677ead96a61f07f/debian/patches/CVE-2026-55199.patch",
      hash = "sha256-AFZa5kohha62aE0if5ckmAdJ0TZNcjfP32yDznoEhNo=",
    },
    std.fetchurl {
      name = "CVE-2026-55200.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/1d4906e6ebe85a9da2931ba33677ead96a61f07f/debian/patches/CVE-2026-55200.patch",
      hash = "sha256-wCAglr8BsBWIhnh3SiFeyKzZmIp8rC5MVfFgoEzp/hE=",
    },
    std.fetchurl {
      name = "libssh-unconst-backport.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/1d4906e6ebe85a9da2931ba33677ead96a61f07f/debian/patches/libssh-unconst-backport.patch",
      hash = "sha256-jc01Fb70GbaD9+RYeSjRaLFBtKLiMPTMuXas21aC0Ag=",
    },
    std.fetchurl {
      name = "CVE-2026-58050.patch",
      url = "https://raw.githubusercontent.com/JuliaPackaging/Yggdrasil/9404aa5dd96c945a790c425a5f49af19ed2a93b0/L/LibSSH2/LibSSH2%401.11/bundled/patches/CVE-2026-58050-3449752.patch",
      hash = "sha256-BZ1ewZgrroev2gkJwdoHCMFJK4wiRmA/Y4tzwaQqBd8=",
    },
    std.fetchurl {
      name = "CVE-2026-58051.patch",
      url = "https://github.com/JuliaPackaging/Yggdrasil/raw/9404aa5dd96c945a790c425a5f49af19ed2a93b0/L/LibSSH2/LibSSH2%401.11/bundled/patches/CVE-2026-58051-a9758da.patch",
      hash = "sha256-fduXIH02uwzqWV2RDidZmaDBy51V8yuC4XKlGYacjxg=",
    },
    std.fetchurl {
      name = "CVE-2026-66032.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/fe2e3c0848f8501bf729d61790360761a20c75f2/debian/patches/CVE-2026-66032.patch",
      hash = "sha256-H6VXhVc7uCFxj/k3Xouyg+8GYpsn/9IecXZrPkzsgks=",
    },
    std.fetchurl {
      name = "CVE-2026-66033.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/fe2e3c0848f8501bf729d61790360761a20c75f2/debian/patches/CVE-2026-66033.patch",
      hash = "sha256-To2ul9ibaAkn0BWNu7fUbpaqHqEX+juUsBbjA0BGF6s=",
    },
    std.fetchurl {
      name = "CVE-2026-66034.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/fe2e3c0848f8501bf729d61790360761a20c75f2/debian/patches/CVE-2026-66034.patch",
      hash = "sha256-xYg9qh87KlExI38snAq5E5hF51mIoaJ1wOX9e1uEdmk=",
    },
    std.fetchurl {
      name = "CVE-2026-66035.patch",
      url = "https://salsa.debian.org/debian/libssh2/-/raw/fe2e3c0848f8501bf729d61790360761a20c75f2/debian/patches/CVE-2026-66035.patch",
      hash = "sha256-+Wr9dp+g347pgKaJYRNRx+EXHA3iOKgOO4tjxi7zkD8=",
    },
  },
  postPatch = [[
substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
]],
  buildInputs = { enewald.zlib },
  propagatedBuildInputs = { enewald.openssl },
  meta = {
    description = "Client-side C library implementing the SSH2 protocol",
    homepage = "https://www.libssh2.org",
    license = "BSD-3-Clause",
  },
}
