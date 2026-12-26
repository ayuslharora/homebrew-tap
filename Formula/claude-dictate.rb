class ClaudeDictate < Formula
  desc "Dictate in any app with Claude Code's /voice"
  homepage "https://github.com/ayuslharora/claude-dictate"
  url "https://github.com/ayuslharora/claude-dictate/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "a66fc33c2c2980e8b848ac73a68522f60ad2fca20ebd91af31152a0181a0e59b"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "all"
    prefix.install "build/ClaudeDictate.app"
  end

  service do
    run opt_prefix/"ClaudeDictate.app/Contents/MacOS/ClaudeDictate"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start it, now and whenever you log in:
        brew services start claude-dictate

      Then turn on Claude Dictate in System Settings > Privacy & Security > Accessibility.
      After an upgrade, macOS may need you to remove it from that list and add it again.

      It needs Claude Code, signed in with a claude.ai account.
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"ClaudeDictate.app"
  end
end
