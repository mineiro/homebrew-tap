class Gaffer < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.3.0/gaffer-macos-arm64.tar.gz"
      sha256 "3f2ce28ad8a5bccfc1e0e310e75b90511ad2301e9b491e2b3ff4fdcc02c3788c"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.3.0/gaffer-macos-x86_64.tar.gz"
      sha256 "d3fee8e97903a293734014e3ba11d8b7c908ce3122f898e020a27c9f71db25df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.3.0/gaffer-linux-arm64.tar.gz"
      sha256 "6081f3fab107ecc50c78649a659b3460dfa64b0fe16d611985f52c67ab46fa73"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.3.0/gaffer-linux-x86_64.tar.gz"
      sha256 "64b80c24d314d4cfa4d650828667b576a2970122c022c79a0c5bb91dd66431d5"
    end
  end

  conflicts_with "gaffer-preview", because: "both install the same commands and manage the same lighting daemon"

  def install
    bin.install "bin/gafferd", "bin/gaffer", "bin/gaffer-tui", "bin/gaffer-mcp", "bin/gaffer-sim"
    prefix.install "COPYING", "licenses"
  end

  service do
    run [opt_bin/"gafferd"]
    keep_alive true
    log_path var/"log/gafferd.log"
    error_log_path var/"log/gafferd.log"
  end

  test do
    assert_equal "gaffer #{version}", shell_output("#{bin}/gaffer --version").strip
    assert_match "gafferd #{version}", shell_output("#{bin}/gafferd --version").strip
  end
end
