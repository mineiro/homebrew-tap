cask "morcego" do
  version "0.3.8"
  sha256 "d7352dab5a3d28ec6697af6014986782bf2d01b2c84afd2909dc3389b4b326f7"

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
