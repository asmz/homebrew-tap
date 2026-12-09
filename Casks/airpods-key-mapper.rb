cask "airpods-key-mapper" do
  version "1.1.1"
  sha256 "1c96ef060102085f452d22785054251994fa6edca6f174748a84ba407ebed036"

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
