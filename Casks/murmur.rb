cask "murmur" do
  version "0.7.0"
  sha256 "5829215822fda5faec787ad00481b9936b100a64a3299f7bf06f0e8f17c14ca1"

  url "https://github.com/MatoMusha/murmur-releases/releases/download/v#{version}/Murmur.dmg"
  name "Murmur"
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
