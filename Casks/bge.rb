cask "bge" do
  version "0.2.0"
  sha256 "e087316deb1a34c9212a41da14d6f6ebfb07604a259c05ae6e9f86a90437f0e8"

  url "https://github.com/dotbge/bge-cli/releases/download/v#{version}/bge-#{version}-macos-universal.zip",
      verified: "github.com/dotbge/bge-cli/"
  name "bge"
  desc "Local-first file encryption CLI for AI agents and scripts (open .bge format)"
  homepage "https://dotbge.app/cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  binary "bge-#{version}-macos/bge"
  manpage "bge-#{version}-macos/bge.1"
end
