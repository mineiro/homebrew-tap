class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.17/leech-macos-arm64.tar.gz"
      sha256 "1f86feee64467c4d420ecef2427f27d35e3dbca431bf01e9e0495f53d7e34428"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.17/leech-macos-x86_64.tar.gz"
      sha256 "141b81278db63568e9a7ef231977827a6b3fb7fb7cd16834e471f5fe8e3a2926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.17/leech-linux-arm64.tar.gz"
      sha256 "e81037276f3ef54b1d085c1ad7a92579216c35546b23827722b9e319f955c017"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.17/leech-linux-x86_64.tar.gz"
      sha256 "9edfd966f3362051172dfa07882fca84075821ea0729236606c4bcd48fa5636e"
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
