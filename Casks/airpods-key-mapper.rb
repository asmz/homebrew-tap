cask "airpods-key-mapper" do
  version "1.1.0"
  sha256 "d48c646512c246bced404fe60205e58dd8b4bed67fbdea8f0c7163e7aba7b56e"

  url "https://github.com/asmz/airpods-key-mapper/releases/download/v#{version}/AirPodsKeyMapper-#{version}.zip"
  name "AirPods Key Mapper"
  desc "Menu bar app that turns AirPods presses into keyboard shortcuts"
  homepage "https://github.com/asmz/airpods-key-mapper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AirPodsKeyMapper.app"

  uninstall quit: "beer.asmz.airpods-key-mapper"

  zap trash: "~/Library/Preferences/beer.asmz.airpods-key-mapper.plist"
end
