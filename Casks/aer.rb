cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.42"
  sha256 arm:          "65008c06a32805b69fe17e5d8dd795688b6e4bfc7d7bf40f61c002d560dc50ec",
         x86_64:       "11abccef605a5260b68c1dc16d5c59b86a16d6bac4ef7618c710eee5340791e4",
         arm64_linux:  "7f993492db8f046a45a8cdd8254d5737eab54ba36b7f91d8e634433d0275581c",
         x86_64_linux: "3286581953c359093810e62be3637cad4d2810b60c1884a48abf9d565f39be80"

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
