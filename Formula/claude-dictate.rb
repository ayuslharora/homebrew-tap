class ClaudeDictate < Formula
  desc "Dictate in any app with Claude Code's /voice"
  homepage "https://github.com/ayuslharora/claude-dictate"
  url "https://github.com/ayuslharora/claude-dictate/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "bbbb25d1bc3efc65942319aecf8513eee8df95a8dcab23a7a209d0a1d318492f"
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
