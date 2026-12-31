class Ysync < Formula
  desc "Peer-to-peer folder synchronization over Yggdrasil"
  homepage "https://github.com/svanichkin/ysync"
  version "0.0.4"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.4/ysync-darwin-arm64.tar.gz"
    sha256 "647318ffe456ba25b1fc330e70ccf2cc4bc8425b6495bcc1b2f3d20bbc70aae7"
  end

  on_intel do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.4/ysync-darwin-amd64.tar.gz"
    sha256 "1f92925dc7ca5ea2ba4e74deb6922084979577ab03d00d26a4481722977b8faf"
  end

  depends_on :macos

  def install
    bin.install "ysync"
    doc.install "README.md", "COMMERCIAL.md", "THIRD-PARTY.txt"
  end

  test do
    assert_match "ysync", shell_output("#{bin}/ysync help")
  end
end
