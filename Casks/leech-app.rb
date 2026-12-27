cask "leech-app" do
  version "0.1.15"
  sha256 "31f086f7bbe90465d3bffe4d93530910c258c0db5b466ab45cdb5925709a9ee8"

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
