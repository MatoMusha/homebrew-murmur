cask "murmur" do
  version "0.7.4"
  sha256 "7f00c900d9598b750d010a06f4c8313487b75d7f9df93b1b33e22731611cccb1"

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
