class GafferPreview < Formula
  desc "Studio lighting daemon, CLI, TUI, and MCP server for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"
  version "0.4.0-rc.1"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.4.0-rc.1/gaffer-macos-arm64.tar.gz"
      sha256 "bdf9f3acd526a4b9d4dcb0117245bbdfc2406cf18af562f87f616d024dce35ab"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.4.0-rc.1/gaffer-macos-x86_64.tar.gz"
      sha256 "d182b27a73701416c711487c62350cb89b52851fa5fea34ff56355e782100b8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/gaffer/releases/download/v0.4.0-rc.1/gaffer-linux-arm64.tar.gz"
      sha256 "e207a1173ea1abafa2b53fd3f842d0537f550ba3f70e5cc4aeb94ea11b9b7199"
    end
    on_intel do
      url "https://github.com/mineiro/gaffer/releases/download/v0.4.0-rc.1/gaffer-linux-x86_64.tar.gz"
      sha256 "69682e5d1f5b3f8e2ff49163c45f7eab60ef6cb4b973bc4886a1600dbd60e899"
    end
  end

  conflicts_with "gaffer", because: "both install the same commands and manage the same lighting daemon"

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
