local freebsd = require("freebsd")

local version = "10.3.2"

return function(platform)
  local build_inputs = {}
  if platform.os == "freebsd" then
    build_inputs = { freebsd.library("libcapsicum"), freebsd.library("libcasper") }
  elseif platform.os == "linux" then
    build_inputs = { enewald.bash, enewald["libudev-zero"] }
  else
    build_inputs = { enewald.bash }
  end

  return std.package {
    pname = "dhcpcd",
    version = version,
    src = std.fetchFromGitHub {
      owner = "NetworkConfiguration",
      repo = "dhcpcd",
      rev = "v" .. version,
      hash = "sha256-tJV533j/nQT/PP5KVPJCgTo0Lu8NNMIGnJBvYUG8ufw=",
    },
    buildSystem = "autotools",
    nativeBuildInputs = { std.hostTool("pkg-config") },
    buildInputs = build_inputs,
    configureFlags = {
      "--sysconfdir=/etc",
      "--localstatedir=/var",
      "--disable-privsep",
      "--dbdir=/var/lib/dhcpcd",
      "--with-default-hostname=enewald",
    },
    makeFlags = { "PREFIX=$(out)" },
    installFlags = {
      "DBDIR=$(TMPDIR)/db",
      "SYSCONFDIR=$(out)/etc",
    },
    meta = {
      description = "Client for the Dynamic Host Configuration Protocol (DHCP)",
      homepage = "https://roy.marples.name/projects/dhcpcd",
      license = "BSD-2-Clause",
      mainProgram = "dhcpcd",
    },
  }
end
