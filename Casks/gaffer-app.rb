cask "gaffer-app" do
  version "0.1.1"
  sha256 "fa268d0ae35b86c38f6f739cb2fe3d4b7aa9b753b6e9e9da5535075e5c461dac"

  url "https://github.com/mineiro/gaffer/releases/download/v#{version}/Gaffer-#{version}.zip"
  name "Gaffer"
  desc "Native desktop studio lighting desk for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"

  depends_on macos: :sequoia

  app "Gaffer.app"

  uninstall quit: "io.mineiro.gaffer"

  zap trash: [
    "~/Library/Application Support/gaffer",
    "~/Library/Logs/gaffer",
    "~/Library/Saved Application State/io.mineiro.gaffer.savedState",
  ]
end
