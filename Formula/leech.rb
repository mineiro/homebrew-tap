class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.10/leech-macos-arm64.tar.gz"
      sha256 "0135af8ffeb8c1e0407d194611e7fd387a89b78efc2b8460ed7b2415bbd6939b"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.10/leech-macos-x86_64.tar.gz"
      sha256 "50fe62dcf4284b9388033b0eac777fbbc286707d4f210b1f0c658e35b2643764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.10/leech-linux-arm64.tar.gz"
      sha256 "906fdde700e926bfc2d5531697415d5f87dbfd5b8a5b8df08b0d9278f9c7f246"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.10/leech-linux-x86_64.tar.gz"
      sha256 "3e9f983cdc8d41cf98c6af9460f362fccdd71d04cd7c3132b06047ccac0f5153"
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
