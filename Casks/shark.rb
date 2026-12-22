cask "shark" do
  version "1.2.1"
  sha256 "f08fc6372e62047120a58308b2ff681365d61648e4b44f34dc6162b62f5fa1c8"

  url "https://github.com/andronasef/shark/releases/download/v#{version}/Shark-#{version}.dmg"
  name "Shark"
  desc "Native Mac file manager for people who live in folders"
  homepage "https://github.com/andronasef/shark"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Shark.app"

  zap trash: [
    "~/Library/Application Support/Shark",
    "~/Library/Caches/com.increasinglabs.shark",
    "~/Library/Preferences/com.increasinglabs.shark.plist",
    "~/Library/Saved Application State/com.increasinglabs.shark.savedState",
  ]
end
