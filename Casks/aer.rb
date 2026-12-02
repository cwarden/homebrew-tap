cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.30"
  sha256 arm:          "1b5976a3feb0df3a1ace256624d44ad82c527bdca3771a7f382a72afc2a0506b",
         x86_64:       "9458ed97bc4456d9ca2b1d01e2052fe04b2225b9a9a79361687f079e98943c44",
         arm64_linux:  "571abec89c608cd165b8975413bd84dd336ba8327dfaff6b3163154b19db8357",
         x86_64_linux: "0f64a320ee0824f677c3cad8dd1ab28a2b2550bc6cbb2d56f492bbd6844afd7c"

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
