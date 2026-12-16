cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.47"
  sha256 arm:          "544749c276d2441e52511148f0d6a1ae9e0ace773ab83a6d26cb5fa89e3e3801",
         x86_64:       "0bc91744d418b47af9870dda208e706ea7128568c5fbf1094caf99d5d499f925",
         arm64_linux:  "11572e97bf13c9a1d4213023e082931232b38575c9f51d082d365125f35bc756",
         x86_64_linux: "26c26f9265449ff31dbc9c8b9db78c122d45df62c35313c0abe7799f3ed76dac"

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
