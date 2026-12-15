cask "taraf" do
  version "0.4.0"
  sha256 "ff68c96251d6a823ef0f3d0200f8a0fc190b18184b35a396cd280a3dae3f5d0c"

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
