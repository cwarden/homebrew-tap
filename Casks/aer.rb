cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.33"
  sha256 arm:          "07ab83dd41468e6be085dcc2727e1d10875c812fcff8169cf5b10197a533c2f4",
         x86_64:       "0014ef2c563fa7e95cc45dc3f9f6dc6115536a3a902f7cfab9cfbbbc546266f7",
         arm64_linux:  "10d50b5f6c921e99cbfa8801760c8eddb2a9f067a242a17634daa584840723fc",
         x86_64_linux: "c92c5f18a35776ff5c1969f22d6e4a2d25fc35e026b5f640066cbc354e1fd41b"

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
