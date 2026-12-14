cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.43"
  sha256 arm:          "aededb8f779665c56824359568a5862308f8ce6e54524ccd4850ca08f01becfe",
         x86_64:       "22181eaa19cb5e927b23d9ceec178c1ecf7c0fd4264f6aa378db01d976757ff5",
         arm64_linux:  "e4a54df4cbc39889b13d4b579eb422aee69b0bcc3860a972b700f012464e86a7",
         x86_64_linux: "d92d0dd0e6bd4a1e8b09385858557e5d9ee47c4c6722f01d184926d50d954743"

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
