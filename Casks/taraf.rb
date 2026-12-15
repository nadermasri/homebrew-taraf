cask "taraf" do
  version "0.3.1"
  sha256 "4e8d8d5ccf8e0117af9c42c89ac7c67999ffe745bdb6ec8b12af1f66764090fc"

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
