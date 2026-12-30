cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.51"
  sha256 arm:          "8929f74f2abaea89c16fd76f2d795ef24b6b09198fc264936f8bfb31c779d403",
         x86_64:       "72376d0daea7a672f615d1976acdb9c733395376b96d880620805ff1af998b36",
         arm64_linux:  "9c1bce639595fc83aef6cb020a6db467f35893d12b260f36f0e9a276f4374d8a",
         x86_64_linux: "337c2297a2d7bce2a7a6229d061d934e757a0f3f7e4347ee1ebd813a93f48d68"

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
