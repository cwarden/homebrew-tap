cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.44"
  sha256 arm:          "9272b2cbd5040c0ca49af33efc51521e4a0d6a04d6f97627f362536468a74a45",
         x86_64:       "7652b3e38e81d0cf0dee35efeed5dfdcbaafcd766f6fbb16a70bfbd4ba3eb5b7",
         arm64_linux:  "f8bf3129738ae95ed86813538e85d396c5dd189568a9569de7dc6ca98a7a2600",
         x86_64_linux: "7fe98a2612d1a7883965ce2b5cc4cba8c0e2654f0a37aa0df209138a7145a0cc"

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
