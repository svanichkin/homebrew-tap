#!/bin/sh
set -eu
tag=$1
printf '%s\n' "$tag" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'
base=https://github.com/svanichkin/ysync/releases/download/$tag
sums=$(curl --retry 3 -fsSL "$base/SHA256SUMS")
sum() {
  sha=$(printf '%s\n' "$sums" | awk -v file="ysync-darwin-$1.tar.gz" '$2 == file {print $1}')
  printf '%s\n' "$sha" | grep -Eq '^[a-f0-9]{64}$'
  printf '%s' "$sha"
}
arm=$(sum arm64)
intel=$(sum amd64)
cat > Formula/ysync.rb <<RB
class Ysync < Formula
  desc "Peer-to-peer folder synchronization over Yggdrasil"
  homepage "https://github.com/svanichkin/ysync"
  version "${tag#v}"
  license "AGPL-3.0-only"

  on_arm do
    url "$base/ysync-darwin-arm64.tar.gz"
    sha256 "$arm"
  end

  on_intel do
    url "$base/ysync-darwin-amd64.tar.gz"
    sha256 "$intel"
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
RB
