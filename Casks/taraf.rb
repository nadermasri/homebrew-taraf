cask "taraf" do
  version "0.4.2"
  sha256 "67ca1fe2f3170e5e5b847404b195c9ef5b0467676a250d4b31fa22ee87a170ce"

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
