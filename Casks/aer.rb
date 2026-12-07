cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.34"
  sha256 arm:          "70ae514c3fb16e2eca76486caca969e3af48e5263e4bf89e21df6d1009f77e0a",
         x86_64:       "6815af777ca287db82793c8ecf1e644a89f55bad36a0dd4e33492f85976e3a3a",
         arm64_linux:  "b89af7a90fb74c1e0c8249aed4b0806b870b76e24e24fa0aa58a1ccbd84826b2",
         x86_64_linux: "00494fae555b7da2862298c2d3ade02a4463be4050d2ec101f7987b794507660"

  url "https://github.com/octoberswimmer/aer-dist/releases/download/v#{version}/aer_#{os}_#{arch}_v#{version}.zip"
  name "aer"
  desc "Apex Execution Runtime"
  homepage "https://www.octoberswimmer.com/tools/aer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  binary "aer"
end
