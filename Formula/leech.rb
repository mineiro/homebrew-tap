class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.13/leech-macos-arm64.tar.gz"
      sha256 "cf21d6c229e85c6a1fa2cdf28db4686c1200e8c2b6484caa2f481238d48fb9ce"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.13/leech-macos-x86_64.tar.gz"
      sha256 "5f47db745693df7962627e99c21ba1c3b93ca50244f046de728290c912e694fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.13/leech-linux-arm64.tar.gz"
      sha256 "5b64ad1ca0f6a5ebe41d30651461830594ef17c4ac572dfc2ea8790d81f4b78f"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.13/leech-linux-x86_64.tar.gz"
      sha256 "cc9b47653e1117db242d3cebaf14ceeaaa41af9d0572f002f6de0adfca22ec4c"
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
