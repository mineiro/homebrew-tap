class Gaffer < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  license "GPL-3.0-or-later"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.2.0/gaffer-macos-arm64.tar.gz"
      sha256 "9afb50b0be5c495ca0a389575c988b4a67e795d48118b32bfc8af040a1f0ab41"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.2.0/gaffer-macos-x86_64.tar.gz"
      sha256 "1e808a932874a5be4465a63e1ee8c3d7631d986adb476462608a833b1b940e40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.2.0/gaffer-linux-arm64.tar.gz"
      sha256 "8181644a7cf13fbf69195a05edabd2503423e16878ba5e1cb8f12d8d81e8580e"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.2.0/gaffer-linux-x86_64.tar.gz"
      sha256 "adcfcad1941ae7bc383b5f00d35f401a3364dedd67838946aaa4b70ce5eab68b"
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
