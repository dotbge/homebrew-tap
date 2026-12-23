cask "bge" do
  version "0.2.1"
  sha256 "a777fdb6d42186cf20e110e9fb12819fab207f34857a7745dbff2f6fce9adb2c"

  url "https://github.com/dotbge/bge-cli/releases/download/v#{version}/bge-#{version}-macos-universal.zip"
  name "bge"
  desc "Local-first file encryption CLI for AI agents and scripts (open .bge format)"
  homepage "https://dotbge.app/cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  binary "bge-#{version}-macos/bge"
  manpage "bge-#{version}-macos/bge.1"
end
