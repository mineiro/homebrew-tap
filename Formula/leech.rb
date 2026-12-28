class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.18/leech-macos-arm64.tar.gz"
      sha256 "a9978d8f8a6833605ba3aebfe8c08fca8ff6efb7a22440605cdf4f8b6bf36077"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.18/leech-macos-x86_64.tar.gz"
      sha256 "81577451515f866f57e1acf710ad67ad7c9e13e98ae5c23a66e07dfa047ade6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.18/leech-linux-arm64.tar.gz"
      sha256 "f0a555ef4d7c7396923a1d92a1d21ee7ecc194fb3c4d2f3860bae934efa4785c"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.18/leech-linux-x86_64.tar.gz"
      sha256 "9835c75845cbba9b8eb74b8c3dc44440774e2a71c484f2d4a70a62da9f1624d8"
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
