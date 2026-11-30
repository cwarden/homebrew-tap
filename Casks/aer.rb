cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.29"
  sha256 arm:          "ce9a4c57aa3ecf1dfe408a8bfedc5c1c42e1f58aa980679aa95065b523bb34c9",
         x86_64:       "4a2c461571a2abb6b8d8c6a2bc70592bccdcc0142b8934bf182a8c51c94246a3",
         arm64_linux:  "f8289433b7c1e1ec30e8dc776c356eb036b91caa257b8585d03a4f785bda2607",
         x86_64_linux: "a003980a9a52d82fdc9cd6b2a371066cffc588bcba29d4b814032eb8e60e02d3"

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
