cask "airpods-key-mapper" do
  version "1.0.0"
  sha256 "e64fe7ac4508ad91ea6179cace373beffe0ad63a6b3ed8ea771cb05dcfc8ab63"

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
