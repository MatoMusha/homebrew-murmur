cask "murmur" do
  version "0.8.0"
  sha256 "1252c3e52fa15285dfb5b395d2488080cda869b373dcea7cc33e99a2f22b6fe7"

  url "https://github.com/MatoMusha/murmur-releases/releases/download/v#{version}/Murmur.dmg"
  name "Murmour"
  desc "Voice front end for coding agents"
  homepage "https://github.com/MatoMusha/murmur-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Murmur.app"

  uninstall quit: "de.matiasmusha.murmur"

  zap trash: [
    "~/Library/Application Support/Murmur",
    "~/Library/Caches/de.matiasmusha.murmur",
    "~/Library/HTTPStorages/de.matiasmusha.murmur",
    "~/Library/Preferences/de.matiasmusha.murmur.plist",
    "~/Library/Saved Application State/de.matiasmusha.murmur.savedState",
    "~/Library/WebKit/de.matiasmusha.murmur",
  ]
end
