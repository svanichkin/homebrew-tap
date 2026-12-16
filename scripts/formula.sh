#!/bin/sh
# formula.sh TAG: Formula/say.rb for Say's release TAG: say, the terminal
# utility, from the release's archive for macOS: one for both processors
# (say-terminal-macos.tar.gz), or for a release without it, one for each.
set -eu
tag=$1
base=https://github.com/svanichkin/say/releases/download/$tag
sum() { curl -fsSL "$base/$1.sha256" | awk '{print $1}'; }

if one=$(sum say-terminal-macos.tar.gz 2>/dev/null) && [ ${#one} = 64 ]; then
	src="  url \"$base/say-terminal-macos.tar.gz\"
  sha256 \"$one\""
else
	arm=$(sum say-terminal-macos-arm64.tar.gz)
	intel=$(sum say-terminal-macos-amd64.tar.gz)
	[ ${#arm} = 64 ] && [ ${#intel} = 64 ] || { echo "no checksums for $tag" >&2; exit 1; }
	src="  on_arm do
    url \"$base/say-terminal-macos-arm64.tar.gz\"
    sha256 \"$arm\"
  end
  on_intel do
    url \"$base/say-terminal-macos-amd64.tar.gz\"
    sha256 \"$intel\"
  end"
fi

mkdir -p Formula
cat > Formula/say.rb <<RB
# Written by scripts/formula.sh for each release of Say: do not edit.
class Say < Formula
  desc "Peer-to-peer video calls over Yggdrasil, in the terminal"
  homepage "https://github.com/svanichkin/say"
  version "${tag#v}"
  license "MIT"
$src

  livecheck do
    url "https://github.com/svanichkin/say"
    strategy :github_latest
  end

  depends_on :macos

  def install
    # Homebrew's bin comes before /usr/bin: it shadows the system's
    # text-to-speech say.
    bin.install "say"
  end

  test do
    assert_predicate bin/"say", :executable?
  end
end
RB
