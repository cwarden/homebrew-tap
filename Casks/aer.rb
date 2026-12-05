cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.32"
  sha256 arm:          "71d3008b43d227a79adccf85620d0cdee419df253f46c66fce2dd33ad48ef39d",
         x86_64:       "b1988e5511cb3cef8550a0908a6b68ceffa1d1072a35266ee80f6eb7d47cb3de",
         arm64_linux:  "8d8731f3c0e62e0d4747a579100d7a8498218e0cae5b0e2cd00b3144717564ed",
         x86_64_linux: "8338de1bf2d3076114f99e1c5ede1335bf94070ac1499d9a204b0ddac1102f8a"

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
