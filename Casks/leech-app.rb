cask "leech-app" do
  version "0.1.14"
  sha256 "68de08c305e51e62e144bd6dbe0ee8cf0ce45c6c0f4149671ba56ce8fce97169"

  url "https://github.com/mineiro/leech/releases/download/v#{version}/Leech-#{version}.zip"
  name "Leech"
  desc "Finds rebuildable build folders and frees their space"
  homepage "https://github.com/mineiro/leech"

  depends_on macos: :sequoia

  app "Leech.app"

  uninstall quit: "io.github.mineiro.leech"

  zap trash: [
    "~/Library/Application Support/Leech",
    "~/Library/Saved Application State/io.github.mineiro.leech.savedState",
  ]
end
