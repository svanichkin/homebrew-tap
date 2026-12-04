cask "say" do
  arch arm: "arm64", intel: "amd64"

  version "3.0.0"
  sha256 arm:   "42b1cc64d8f26fcc5677c6bcd1c27d1b35b11e10641c4794b6f16410eaa009fd",
         intel: "36909b5f5834121223154e0f71547e6f313e80c31a7feaef8b29c2a8ca6efebb"

  url "https://github.com/svanichkin/say/releases/download/v#{version}/say-macos-#{arch}.zip"
  name "Say"
  desc "Peer-to-peer video calls over Yggdrasil, in a window or a terminal"
  homepage "https://github.com/svanichkin/say"

  depends_on macos: ">= :tahoe"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Say.app"
  # The same binary in the terminal; Homebrew's bin comes before /usr/bin,
  # so it shadows the system's text-to-speech say.
  binary "#{appdir}/Say.app/Contents/MacOS/say"
end
