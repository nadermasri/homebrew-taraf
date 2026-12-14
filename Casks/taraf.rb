cask "taraf" do
  version "0.1.0"
  sha256 "84c9dbf25e4ec07f2007024d5068c13ba8938b9102167c4b6992a60546f32b90"

  url "https://github.com/nadermasri/taraf/releases/download/v#{version}/Taraf-#{version}.zip"
  name "Taraf"
  desc "Turns the MacBook notch into a panel for music, calendar, clipboard and files"
  homepage "https://github.com/nadermasri/taraf"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Taraf.app"

  uninstall quit: "com.nader.Taraf"

  zap trash: [
    "~/Library/Caches/com.nader.Taraf",
    "~/Library/HTTPStorages/com.nader.Taraf",
    "~/Library/Preferences/com.nader.Taraf.plist",
  ]
end
