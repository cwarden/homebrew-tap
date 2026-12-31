cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.53"
  sha256 arm:          "5c6297f843fbbb6f95a496c1a81234bd67dd6c1428faf238d62db2a8fb222a72",
         x86_64:       "9a4d19c5b9e370b6d0930e3ea4894ddef82f932cede8c9c120e5ea09bb3d190b",
         arm64_linux:  "42e3c75aea2b09c96a79a42454615b0e832dfa61c74a78b16fba1e9497390ff0",
         x86_64_linux: "d547de317da2a2434f200d6ed7a4053c7b38e5c2ea0a4166a55f43f366d66a7f"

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
