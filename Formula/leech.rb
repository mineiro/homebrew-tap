class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.8/leech-macos-arm64.tar.gz"
      sha256 "50e2341aa14512aa5b405f0b8c6a7eea6da481a96b9bb429698ba91e34583a42"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.8/leech-macos-x86_64.tar.gz"
      sha256 "20646a61dfb7f063963aae29c48e8b98a4e39ce90726cf88de19f403220ae7f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.8/leech-linux-arm64.tar.gz"
      sha256 "27a68897c9f499ccca16f4fb150d976123ec451fb04606bf549e3759375cb700"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.8/leech-linux-x86_64.tar.gz"
      sha256 "7b403d6df0048f82ac02aafe92f023e7b0d6c2464e7235e00dc6dd2d010667b9"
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
