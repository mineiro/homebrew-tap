cask "morcego" do
  version "0.3.7"
  sha256 "28ebe11bb8d68ade072c8eecfeb70f03a141628db2a1be07b82acd77840096d9"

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
