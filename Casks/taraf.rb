cask "taraf" do
  version "0.3.0"
  sha256 "d74ee8ed365b2e19faa539dcfdef2adb0cf361670d5400e01196b1f2ca8b06a8"

  url "https://github.com/nadermasri/taraf/releases/download/v#{version}/Taraf-#{version}.zip"
  name "Taraf"
  desc "Turns the MacBook notch into a panel for music, calendar, clipboard and files"
  homepage "https://github.com/nadermasri/taraf"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Taraf.app"

  uninstall quit: "com.nader.Taraf"

  zap trash: [
    "~/Library/Caches/com.nader.Taraf",
    "~/Library/HTTPStorages/com.nader.Taraf",
    "~/Library/Preferences/com.nader.Taraf.plist",
  ]
end
