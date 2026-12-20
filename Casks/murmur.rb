cask "murmur" do
  version "0.6.0"
  sha256 "30c33fd335fcfc0769ef29cec46982e89ef8278cb22216914d63a9edbef9fcf5"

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
