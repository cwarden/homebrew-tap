cask "aer" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.6.39"
  sha256 arm:          "803b65acf7c5617e4dfda9a4156ebe78f7b99f9dac78e9a82ef6b2abee29599b",
         x86_64:       "f8869cfd2bc222ca888821299c72e20fe5254d78365a0cc628b23c5720d222f5",
         arm64_linux:  "55d10f020fa55d0e6d657bfe3461165bd059b2bfc63a294e31a04fbc433a2066",
         x86_64_linux: "72e773aa3b28ef8d1d1f6739195db83bd33d85cbfb0c4abde6c6563d03c11932"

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
