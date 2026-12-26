class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.3/leech-macos-arm64.tar.gz"
      sha256 "260c000b396e0031ba34eee01fb6bf63d2abd5ebb4f884bd817b0664c6e3ca63"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.3/leech-macos-x86_64.tar.gz"
      sha256 "710136ffcd7708e77479ab2431ee49fde1ee347897ba99423f2634d7a275ceb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.3/leech-linux-arm64.tar.gz"
      sha256 "c6090d8a741f6d7721332464d1c5f460aa4d374ee4e6c0bf00a4eb73ed704047"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.3/leech-linux-x86_64.tar.gz"
      sha256 "85f0833aa8e22cf9005bd14e8185cf8861d8e3ac03da82cd8e0032c281c65442"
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
