cask "leech-app" do
  version "0.1.12"
  sha256 "985964d10f3b43ecaac83eabddcb1eb4eb6ce4a39a2d2e372da7c3aa32c44168"

  url "https://github.com/mineiro/leech/releases/download/v#{version}/Leech-#{version}.zip"
  name "Leech"
  desc "Finds rebuildable build folders and frees their space"
  homepage "https://github.com/mineiro/leech"

  depends_on macos: :sequoia

  app "Leech.app"

  uninstall quit: "io.github.mineiro.leech"

  zap trash: "~/Library/Saved Application State/io.github.mineiro.leech.savedState"
end
