cask "dictator" do
  version "0.5.0"
  sha256 "8370de29fba51090b1d96e25892499bccdf5ca11f2dd7154c40a140f1e176b11"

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
