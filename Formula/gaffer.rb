class Gaffer < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  license "GPL-3.0-or-later"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.2/gaffer-macos-arm64.tar.gz"
      sha256 "864ddcff2960ccbdd714bd0ff5ad36e4c37230826841213c69094fe700b965e6"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.2/gaffer-macos-x86_64.tar.gz"
      sha256 "a12eb55677bf249ff3da64de4c811b8e699dd636d72dad0084343ea7cd1941be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.2/gaffer-linux-arm64.tar.gz"
      sha256 "0ca77bf93f945a922908adb41af6155f6754ba63d94c0c29e12b0c97203dc202"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.2/gaffer-linux-x86_64.tar.gz"
      sha256 "278dd4500235a9500732de6efee0cb174729230326e49017c3ab1b8054a94b06"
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
