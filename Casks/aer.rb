cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.28"
  sha256 arm:          "ef51d7f56a84ac7a4734f9b8514785660d4b0e7c2e7127da3be23d525db7bf5b",
         x86_64:       "7d02ce6084a65284d68c64cde2641b695811ae67b39442779895af3973cacc11",
         arm64_linux:  "36b0cbf40091278f1d285be0b4a2b7ef476a5d0a18c7bb97d62c1c299a2a14e7",
         x86_64_linux: "b27113c6e85be8927d686bce8d159f788a9435293096162f35e85296a36c4114"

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
