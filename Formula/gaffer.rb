class Gaffer < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  license "GPL-3.0-or-later"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.0/gaffer-macos-arm64.tar.gz"
      sha256 "d6916587c160126aec8db365e3c3cb42c892d83bc481d12158141963b99c84f5"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.0/gaffer-macos-x86_64.tar.gz"
      sha256 "a0cddef5d767a1a6113bd5bb0e86e7fe5661a1193acca022c089a2e4ec14e8e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.0/gaffer-linux-arm64.tar.gz"
      sha256 "ba2aa15df0443b8e29727cff1af39706979e054a637d38203bdcca7efcd15491"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.1.0/gaffer-linux-x86_64.tar.gz"
      sha256 "b04f2075eff554849cf0746877a621101700b5521d6e34b440b9743294c2006d"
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
