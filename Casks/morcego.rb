cask "morcego" do
  version "0.3.6"
  sha256 "14b1f25ff0ab26750ed409620801adc8fbf896e18cc768b6bd98d59c775db4e6"

  url "https://github.com/mineiro/morcego/releases/download/v#{version}/Morcego-#{version}.zip"
  name "Morcego"
  desc "Software-defined radio receiver"
  homepage "https://github.com/mineiro/morcego"

  depends_on macos: :sequoia

  app "Morcego.app"
  binary "#{appdir}/Morcego.app/Contents/Resources/bin/morcego"

  uninstall launchctl: "app.morcego.login",
            quit:      "app.morcego"

  zap trash: "~/Library/Application Support/Morcego"
end
