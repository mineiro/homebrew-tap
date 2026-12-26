class Leech < Formula
  desc "Find rebuildable build folders and print the commands to delete them"
  homepage "https://github.com/mineiro/leech"
  license "MIT"

  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.5/leech-macos-arm64.tar.gz"
      sha256 "5c1ef149936e923fe165a0d90ea56c2f346bf179d168e3a6a7fbeb26d18bb909"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.5/leech-macos-x86_64.tar.gz"
      sha256 "05cd553521dee967deabb3a7f0a11fef7f60f13d7032a99256df126a1c6d82dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mineiro/leech/releases/download/v0.1.5/leech-linux-arm64.tar.gz"
      sha256 "2c5f8e2c60ec012deccf4cb27e10e53920d7c57586b7d111e227cc64513b89f9"
    end
    on_intel do
      url "https://github.com/mineiro/leech/releases/download/v0.1.5/leech-linux-x86_64.tar.gz"
      sha256 "98282d26332cd94872431cfd9c4045a7dd985776aff49808b4844ebd11287d3f"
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
