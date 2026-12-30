cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.52"
  sha256 arm:          "9e7ea5dfa73a886767f3addf257cc8b4ab8a197be3df146497e8655bcc3eca14",
         x86_64:       "7e18823e07bc6ed6c6ae9bb7f81b3387a77a605b4bcade102a4e497d720a996b",
         arm64_linux:  "ec4c40cae0196920fab8faed3ae8bb4e9b5fe1332d9cb4bbfd7f401fae5d2a9b",
         x86_64_linux: "78799565b601e52557b66e65eb115a884a9b335df2a9aa70544131b319f6b2be"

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
