cask "gaffer-app" do
  version "0.1.0"
  sha256 "02eb4cb7fc38e181f5116f1c185dad8f34f856d7a02c8543b370666ab9d386ac"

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
