class Gaffer < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  license "GPL-3.0-or-later"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.1/gaffer-macos-arm64.tar.gz"
      sha256 "aa4eeee0a49b4b3a668d7f84ed0ae820878ddf4eb08e6eb887be9368288aaa65"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.1/gaffer-macos-x86_64.tar.gz"
      sha256 "1e6ef0d3914b8bd5f5a0c923d6c5f848521f0127b9b0bcc73e3023de9bf46576"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.1/gaffer-linux-arm64.tar.gz"
      sha256 "4602dc0f193c3983ceef335a1a823e13ae81122eef2b437b5af2e99a47b26743"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.1/gaffer-linux-x86_64.tar.gz"
      sha256 "19388f8a1b672822ffbc2a40330037b9bba0c701effe42255f9f1f40327f8b3e"
    end
  end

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
