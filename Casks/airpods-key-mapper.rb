cask "airpods-key-mapper" do
  version "0.1.1"
  sha256 "fbbaafc5578ec89e972894e45c4df18c666dc5877055f52c631664c3f2cfac58"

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
