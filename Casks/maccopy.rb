cask "maccopy" do
  version "2.0.0"
  sha256 "c6309177ed1449c65dd83729b9e359b2e635838db5634cee9f3f52a0b6527c24"

  url "https://github.com/maccopy/maccopy/releases/download/v#{version}/Maccopy-#{version}.tar.gz"
  name "Maccopy"
  desc "Menu bar clipboard history manager"
  homepage "https://maccopy.github.io/maccopy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Maccopy.app"

  zap trash: [
    "~/Library/Application Support/Maccopy",
    "~/Library/LaunchAgents/com.maccopy.maccopy.plist",
    "~/Library/Logs/Maccopy.log",
    "~/Library/Preferences/com.maccopy.maccopy.plist",
  ]
end
