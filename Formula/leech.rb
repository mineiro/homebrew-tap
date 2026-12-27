class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.15/leech-macos-arm64.tar.gz"
      sha256 "69f1bcb9f71d4b76f54e6f96272a6b3a7635ced1558e8ae5717b8c83d37e62a8"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.15/leech-macos-x86_64.tar.gz"
      sha256 "db9965d1be23ac54cb5bf1c7bc790252d99d88e8c86bfc37bce165651b4d2fe2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.15/leech-linux-arm64.tar.gz"
      sha256 "8e92a7d105965ba3ecf398c803baef2d97dee96cfa0fcda62283c0b465d479ad"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.15/leech-linux-x86_64.tar.gz"
      sha256 "cfc39ddcd7137930f16a3347e050ac6211a9907a0d82c16792e454acc5fd849a"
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
