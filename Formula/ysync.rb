class Ysync < Formula
  desc "Peer-to-peer folder synchronization over Yggdrasil"
  homepage "https://github.com/svanichkin/ysync"
  version "0.0.3"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.3/ysync-darwin-arm64.tar.gz"
    sha256 "1b0005f601e59714debd207c0f83b2a3c6fc2a8eb9e367bf8933c1f593967d6d"
  end

  on_intel do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.3/ysync-darwin-amd64.tar.gz"
    sha256 "a7e07f8e57cadfd62bc5ea7ccb13e6bdf9c5665685e86b15b3b7a9bafe6d4f60"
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
