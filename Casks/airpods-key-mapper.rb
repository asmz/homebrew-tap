cask "airpods-key-mapper" do
  version "0.1.2"
  sha256 "f670ecadf229796aca1ef72e729e52c59fe9a56a0b579c982d71bb84b3b25d83"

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
