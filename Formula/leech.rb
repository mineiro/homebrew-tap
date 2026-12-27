class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.12/leech-macos-arm64.tar.gz"
      sha256 "869860fe339edcf83b7377bc7afc25201398c36f5161956ba79f664ca4dc3bd4"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.12/leech-macos-x86_64.tar.gz"
      sha256 "011fe962c3b6344eafffc188d9ccd0b43e2c4bd0bfa5f537ef733e3a475b1d14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.12/leech-linux-arm64.tar.gz"
      sha256 "e160a951555ade262c06341b1d909828833c3cef9469d5fe49179c07705218b8"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.12/leech-linux-x86_64.tar.gz"
      sha256 "678e61db6f42b41bcbb7499dd15eaed0c990168bb8d20b03dd845f21b6567f39"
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
