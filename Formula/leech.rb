class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.14/leech-macos-arm64.tar.gz"
      sha256 "e741d665b7e26b66ddb1630b6f37cdb49d8b418d6dd070e23ea364fa96dbcdff"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.14/leech-macos-x86_64.tar.gz"
      sha256 "0f873023c3c336b48df78ad536dc35979e082da05071159e0a06b27904a659ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.14/leech-linux-arm64.tar.gz"
      sha256 "aa95a45f23cce91c7fa1b705e45aaad1f53dab70625c399391a9e61db6bc9e5e"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.14/leech-linux-x86_64.tar.gz"
      sha256 "9e598a4497c28e74df037b43027810be6170cd20ad662ebbf96a541417a438f4"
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
