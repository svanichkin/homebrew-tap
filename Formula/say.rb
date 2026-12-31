# Written by scripts/formula.sh for each release of Say: do not edit.
class Say < Formula
  desc "Peer-to-peer video calls over Yggdrasil, in the terminal"
  homepage "https://github.com/svanichkin/say"
  version "3.1.1"
  license "MIT"
  url "https://github.com/svanichkin/say/releases/download/v3.1.1/say-terminal-macos.tar.gz"
  sha256 "883988f68b91a1de6b14ed753eaf1010128aebda9cfd95e209340f16f26eff73"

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
