cask "gaffer-app@preview" do
  version "0.4.0-rc.1"
  sha256 "92fb1deddb0cc91ee2e26925dcc2adcc2f7324178e899ee057715c8ce21b0ec0"

  url "https://github.com/mineiro/gaffer/releases/download/v#{version}/Gaffer-#{version}.zip"
  name "Gaffer"
  desc "Native desktop studio lighting desk for Elgato lights"
  homepage "https://github.com/mineiro/gaffer"

  conflicts_with cask: "gaffer-app"
  depends_on macos: :sequoia

  app "Gaffer.app"

  uninstall quit: "io.mineiro.gaffer"

  zap trash: [
    "~/Library/Application Support/gaffer",
    "~/Library/Logs/gaffer",
    "~/Library/Saved Application State/io.mineiro.gaffer.savedState",
  ]
end
