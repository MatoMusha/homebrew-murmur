cask "murmur" do
  version "0.5.4"
  sha256 "12894bdb18e92887b31621ae41425a00c543c652eac5cfe972b4c384482788c2"

  url "https://github.com/MatoMusha/murmur-releases/releases/download/v#{version}/Murmur.dmg",
      verified: "github.com/MatoMusha/murmur-releases/"
  name "Murmur"
  desc "Talk to your coding agent from anywhere on your Mac"
  homepage "https://github.com/MatoMusha/murmur-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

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
