cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.41"
  sha256 arm:          "1c0f5c5f4ba4172657a40c421437fd2a210b40b5c645467adb54709a32816d33",
         x86_64:       "eb833519973441b38c0bcf059cc8d83d45e20bc3baa2c919aa24c53f63a4f940",
         arm64_linux:  "a42b2cdca497d0c2213bc2cf761c63e96d74a62ccb160450535c1b8b49b793dc",
         x86_64_linux: "8391e6fd6427d453ae8810ef4d1e3e81c3ece28eceeddb7d39341a0ed0f3c42b"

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
