cask "morcego" do
  version "0.3.5"
  sha256 "c3b9015b1216bd673b6cdba2f975e5e0542ed3541b5ed35cfc3afaaccf8f5471"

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
