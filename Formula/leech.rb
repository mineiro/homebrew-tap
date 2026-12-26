class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.4/leech-macos-arm64.tar.gz"
      sha256 "7a8d406589828b1d0cd9739f2dbaf3d28ae94f0b00232e9f9f8274b695f8cc28"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.4/leech-macos-x86_64.tar.gz"
      sha256 "742c5fff1670013d228a7cb1b17a7f89196b9bbded76a4404f28c182b1997fc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.4/leech-linux-arm64.tar.gz"
      sha256 "4c34bea4010b1eb7c8523278b85b4de0ac98cd8224ff8dc2e580a68f0712175e"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.4/leech-linux-x86_64.tar.gz"
      sha256 "111aea5f7e284c4dd8eaaff6699f221d289567d22b8b8b7e3917152f4f11e728"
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
