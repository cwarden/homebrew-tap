cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.50"
  sha256 arm:          "0df941f1624c3ef07944f8fd52bdce1070be7f9f0eca0f253ef7b356852c2c8a",
         x86_64:       "70004067c7dbd5dbbe8315c3488b648200e08bd4ef65931f307e9608a3d55766",
         arm64_linux:  "03d1d2e18cd4fe214a4fb9e426d2532d9a9cad0b6c6845a3e53029edeefd9645",
         x86_64_linux: "125b9ad0a0d2a53850fcc795a9010ed34096799030a85b6a650e4086856d0c96"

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
