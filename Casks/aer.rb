cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.37"
  sha256 arm:          "b42b6963dd5d9c7d23d597401baccb4993866e747d6883e259228510c874e306",
         x86_64:       "3932ccc89724ec19cf0f6b233e0e698d732dcec4d3762f87d0102e3b61804407",
         arm64_linux:  "8f26fae6eab3fa56922cf7a70b05d6659696f26ea2536351d8d7a471545500e2",
         x86_64_linux: "02aa3e9cdf235659e8fac0b4418b1c03fe719d4aa3ea16a71bcd1ff54defff26"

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
