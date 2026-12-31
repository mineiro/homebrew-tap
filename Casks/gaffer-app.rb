cask "gaffer-app" do
  version "0.3.0"
  sha256 "113a2d5b2a932b169b1724e9e05d106914063e0b0327fef280e7c37a2bd16961"

  url "https://github.com/mineiro/gaffer/releases/download/v#{version}/Gaffer-#{version}.zip"
  name "Gaffer"
  desc "Native desktop studio lighting desk for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"

  conflicts_with cask: "gaffer-app@preview"
  depends_on macos: :sequoia

  app "Gaffer.app"

  uninstall quit: "io.mineiro.gaffer"

  zap trash: [
    "~/Library/Application Support/gaffer",
    "~/Library/Logs/gaffer",
    "~/Library/Saved Application State/io.mineiro.gaffer.savedState",
  ]
end
