cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.38"
  sha256 arm:          "4b733dd207bd6bca3ccbcd34803c2427b3dd8a33c70621379dddfee2c81ef610",
         x86_64:       "53ae29049987398f8a43436c74ed110be2b9aaabb37b966616ecce24449e1330",
         arm64_linux:  "238b7917dbb9fd7a3872e6e7a4c764e5714656825e88288d45cf39f32ac17ee1",
         x86_64_linux: "a8ec2c38c970a320263ff8cd1d3a63cbd5ef02b678366a8e70e9e4bf4974c00c"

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
