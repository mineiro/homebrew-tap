cask "morcego" do
  version "0.3.0"
  sha256 "3775a05e20f27ce26e18c422e6b844732e8a082ee4882c533fce838b751e6831"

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
