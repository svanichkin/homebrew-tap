# Written by scripts/formula.sh for each release of Say: do not edit.
class Say < Formula
  desc "Peer-to-peer video calls over Yggdrasil, in the terminal"
  homepage "https://github.com/svanichkin/say"
  version "3.0.5"
  license "MIT"
  on_arm do
    url "https://github.com/svanichkin/say/releases/download/v3.0.5/say-terminal-macos-arm64.tar.gz"
    sha256 "f1fe92ffc5a97110aacdca64e2619daf7818b7b3627d4418c67e4f2c937cd747"
  end
  on_intel do
    url "https://github.com/svanichkin/say/releases/download/v3.0.5/say-terminal-macos-amd64.tar.gz"
    sha256 "3e9875eafded0843fd4ccd01676c0413b2e0f1c74b7129bcbd88663a18b8b328"
  end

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
