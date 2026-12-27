class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.7/leech-macos-arm64.tar.gz"
      sha256 "b94a304b1ccf6597b494e48691e07713edf5c2b67be6b915168c8a5181f0fd2a"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.7/leech-macos-x86_64.tar.gz"
      sha256 "7d90d3271a7708c66c49797a4f099ca9385c490f6bb2b8588a979798617e5eb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.7/leech-linux-arm64.tar.gz"
      sha256 "7cdb4d2bf53c8438614145d2a289e507487e202d51e51b7990d822a8d5f05cc7"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.7/leech-linux-x86_64.tar.gz"
      sha256 "d3c0dbe21e23474ab86692639cc7cbfb4a3bfdb471ec6d75ebbc9bab33b5b0b9"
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
