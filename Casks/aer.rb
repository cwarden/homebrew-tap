cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.35"
  sha256 arm:          "662f0963f6978b08caaa926692b381119fd848e09faa428b10350c3e35357cb9",
         x86_64:       "28c8a2c08922dee5eb6b2803eb25f003a8ff3e0635052516c34060d785f4d2cc",
         arm64_linux:  "717cb1bc866ab6f83e4de4bb6e6ac93340361bb4f274a9e52f1d1fb23e26a121",
         x86_64_linux: "f60a66b49ba312c4ae9cb924ff7a9217b95eb79c156fa9ab02406edf3b798afd"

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
