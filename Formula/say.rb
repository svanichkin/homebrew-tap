# Written by scripts/formula.sh for each release of Say: do not edit.
class Say < Formula
  desc "Peer-to-peer video calls over Yggdrasil, in the terminal"
  homepage "https://github.com/svanichkin/say"
  version "3.0.8"
  license "MIT"
  url "https://github.com/svanichkin/say/releases/download/v3.0.8/say-terminal-macos.tar.gz"
  sha256 "abbf01597c75f90f1a50a3be19cbac8b3b549156bfbc450c4d19ced53b1ba9ec"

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
