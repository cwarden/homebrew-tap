cask "apexfmt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.72.0"
  sha256 arm:          "b03f00c37af46ad830574f77a861b23e0183b7890c51378f01e822fdef08cfc3",
         x86_64:       "bc7fed9052289c0b8b54e36f9a6ab590f63ba8a0833fa46e1d51b263a4f72a64",
         arm64_linux:  "8d5b114d3940d89ba2a4b998268e18a284fa317b3bfa6012440da758c729d633",
         x86_64_linux: "80ad08e690d96e22311347209e159865bb6cbeeaa19f882bd914ccc8eba60f87"

  url "https://github.com/octoberswimmer/apexfmt/releases/download/v#{version}/apexfmt_#{os}_#{arch}_v#{version}.zip"
  name "apexfmt"
  desc "Format Apex code automatically"
  homepage "https://www.octoberswimmer.com/tools/apexfmt/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "apexfmt"
end
