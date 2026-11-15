cask "shark" do
  version "1.0.0-alpha.5"
  sha256 "4ee56ddc38270321137f26005a223e503ffb23eb0b1a3abb57a2933a91c7714c"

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
