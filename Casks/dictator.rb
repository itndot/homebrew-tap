cask "dictator" do
  version "0.5.1"
  sha256 "f58f98de63f05213e6550e14930f31904bbad74996dcd9eb04ae918d41eb8d14"

  url "https://github.com/itndot/dictator/releases/download/v#{version}/Dictator-#{version}.dmg"
  name "Dictator"
  desc "Offline voice dictation: press a key, speak, text appears in the active field"
  homepage "https://dictator.itndot.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Dictator.app"

  zap trash: [
    "~/Library/Application Support/Dictator",
    "~/Library/Caches/ru.itndot.dictator",
    "~/Library/HTTPStorages/ru.itndot.dictator",
    "~/Library/Logs/Dictator",
    "~/Library/Preferences/local.dictator.plist",
    "~/Library/Preferences/ru.itndot.dictator.plist",
  ]
end
