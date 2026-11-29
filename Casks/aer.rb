cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.27"
  sha256 arm:          "d37d359d88ee8d8f2b770244f1fa648c1e01b3287114547ba8cf6185d4f914a0",
         x86_64:       "7821dc2b3c9d34b315d42537d45f575f40b8fa90945a2b2255ac7447e9f2b875",
         arm64_linux:  "e1f53b972b6c48c794986f12ecd667b411b2b81757a81f224702f0405aecbbc7",
         x86_64_linux: "5a6b4f63c5d8d2af3a39a355729a6e10005617bcc69a0d429891b384aa96e627"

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
