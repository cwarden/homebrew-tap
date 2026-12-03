cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.31"
  sha256 arm:          "00f235f958d8530b98ff1d75d39131f97ec8df60704dfa0fb6c5fdb88d2f5aca",
         x86_64:       "711ee1a0b032b7701e0fd817404ab243a8f46f3b9c534e15ceb9e5ede8dd7b6e",
         arm64_linux:  "4d47c2e0497dc16076b605d755c5ac446b9af2340539c2d2fb6a2b7f3fac78fa",
         x86_64_linux: "0ce7edeb4990ac14d2f416d0661ea24ab49e62638dc1e9eef101a99e05580bf8"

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
