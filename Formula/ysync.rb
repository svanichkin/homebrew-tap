class Ysync < Formula
  desc "Peer-to-peer folder synchronization over Yggdrasil"
  homepage "https://github.com/svanichkin/ysync"
  version "0.0.2"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.2/ysync-darwin-arm64.tar.gz"
    sha256 "916eb895e478be7fab98169dcd1473c17e4e9294b23041584c4821c9aef252d8"
  end

  on_intel do
    url "https://github.com/svanichkin/ysync/releases/download/v0.0.2/ysync-darwin-amd64.tar.gz"
    sha256 "6bec243f20126f0e996c8929a1c8ea94467ad53df2fd5ed8f0e1100a506d4e20"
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
