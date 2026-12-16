cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.46"
  sha256 arm:          "835d1378b26e8e9cf61a7a702bd658fb78a6f598a603bc26928766fb5134bdfc",
         x86_64:       "64fc0dda9f6eb2874a672153b1713a9f02362ff4eebaf16539d1cf67d344179c",
         arm64_linux:  "d4379c814be46d948adcaf3840191cc28630e94f83a0e21f275350d05cc7138f",
         x86_64_linux: "1b573e72e508dc04301a1f3140179fd0354d3f2a1dc955df87fa229d2694657a"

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
