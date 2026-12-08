cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.36"
  sha256 arm:          "37f7711eccde86fde7d5ef84ade661edd9124884009f10c0d2164f831252327f",
         x86_64:       "40b4c90a156c3d81f78059e6a4cd92782b8a99c295ba21ceaecf6d566f70f6e1",
         arm64_linux:  "117eed61a190eb21a1d9bf3ef4acd8f76fe57e18a8e8f2530523415881fc5584",
         x86_64_linux: "a05aa66462d3a713a3ef7cf0c2d4dc1c378970aa7db42e89b655e88c3a8fc9b6"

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
