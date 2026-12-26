class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.6/leech-macos-arm64.tar.gz"
      sha256 "f606916318f0a601bd8c62314882992aa52f071a2e80a4ba1ed2ad0c79c4a585"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.6/leech-macos-x86_64.tar.gz"
      sha256 "c10f50455efb16726c4e7b7c70e5ccb075a5e72a53e4634dfd13034a51fdc3a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.6/leech-linux-arm64.tar.gz"
      sha256 "67f194fedf80eb2628d003da28508da65051e5e0d6ec45cce3926d4f04b1db5d"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.6/leech-linux-x86_64.tar.gz"
      sha256 "a162725b026ebd91d43d230e0befadee7f365c186ac31a1a206f6a1f45733149"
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
