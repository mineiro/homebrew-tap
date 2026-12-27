class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.9/leech-macos-arm64.tar.gz"
      sha256 "93e52d00749fa61e788653660227e0613efbb29c347a56dc8a7a30833783813c"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.9/leech-macos-x86_64.tar.gz"
      sha256 "9efc0cd7bbc69e3a45ee3acfdd1f3bd078809be4786351d5343ddf94d4a75f42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.9/leech-linux-arm64.tar.gz"
      sha256 "5799804f6b446173ea1317a787e92a40b0234cf635486135cb3db514ff3b6a29"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.9/leech-linux-x86_64.tar.gz"
      sha256 "070b3bce017e953d7ade0956e0689ab782bc3db9d5631b6807ea9a23a3ec6f62"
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
