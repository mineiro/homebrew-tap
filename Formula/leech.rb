class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.19/leech-macos-arm64.tar.gz"
      sha256 "14e570b7017f36b966585de20327705132257ed616191680b36ecae6b877ca30"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.19/leech-macos-x86_64.tar.gz"
      sha256 "757950883ec1a4860d16e3bb88366942cecbc3d839f5f222635079ee5644103f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.19/leech-linux-arm64.tar.gz"
      sha256 "4a8f8b7d19ac8522e71bf33820d214d666859ac49daa213533bd6ef2c723e91d"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.19/leech-linux-x86_64.tar.gz"
      sha256 "08d5b3f9802c7293da74862928e144af2ba65a85a52d63ae47d05fe0e663ef4c"
    end
  end

  def install
    bin.install "leech"
    prefix.install "licenses"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/leech --version").strip
    (testpath/"app/target").mkpath
    touch testpath/"app/Cargo.toml"
    (testpath/"app/target/main").write "built"
    assert_match "#{testpath}/app/target", shell_output("#{bin}/leech #{testpath}")
  end
end
