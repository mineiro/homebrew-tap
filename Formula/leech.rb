class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.2.1/leech-macos-arm64.tar.gz"
      sha256 "328cfc4676242a391d38ec948814b2c5db526de4e4278d333df556283d66792e"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.2.1/leech-macos-x86_64.tar.gz"
      sha256 "5c39a29828544a26752c0569485a9d444c3b9c64dd40b6dc5fdf226c44ed7137"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.2.1/leech-linux-arm64.tar.gz"
      sha256 "c3de2d9fc05921afc119cd8eb191fde943a0ac1cab942827b95dee97acba2d00"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.2.1/leech-linux-x86_64.tar.gz"
      sha256 "ba6bd0efa4967ecacf97f05383800b0e406f35eb5d02b39c30d05d9f3abdff3d"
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
