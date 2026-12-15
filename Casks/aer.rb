cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.45"
  sha256 arm:          "584d6e346da66e18083899a5c77f4bc0977166cdbfdb3fab5dfcacb5147e62f3",
         x86_64:       "5a7cc4a7e382384f21ddb8fa4d75494fada1822376e0011e16a9b81d85f68b22",
         arm64_linux:  "c8325ad913c3f12a53fff77a7b9b6405a892a9af5d3dd518ccca8d19397c2a60",
         x86_64_linux: "c494586055f2f8b69c283ac32c01ec943c55c3f9565dd5424fb415e4b43be309"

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
