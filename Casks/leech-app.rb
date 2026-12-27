cask "leech-app" do
  version "0.1.13"
  sha256 "3acc55b7a1b09de84ef281ac458d5ea1e171fcd4674f0b532471e55c6941c904"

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
