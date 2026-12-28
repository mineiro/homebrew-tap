cask "leech-app" do
  version "0.1.17"
  sha256 "585864371b67f2a155577c0f476b0dc427f5737c55d2dd312ed83e4bfc01b811"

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
