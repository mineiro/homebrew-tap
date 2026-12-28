cask "gaffer-app" do
  version "0.2.0"
  sha256 "3349de40138a42341e2413e7c55db2f6b3225a9142ebe98eb01b4240db54d41b"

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
