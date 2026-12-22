class ClaudeTouchbar < Formula
  desc "Claude Code on the MacBook Pro's Touch Bar"
  homepage "https://github.com/ayuslharora/ClaudeTouchBar"
  url "https://github.com/ayuslharora/ClaudeTouchBar/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5e01dc6c264c0ae831a8373768a5f875b9399759c36b14de4249a09239738ce9"
  license "MIT"

  depends_on macos: :monterey

  def install
    system "make", "all"
    prefix.install "build/ClaudeTouchBar.app"
  end

  service do
    run opt_prefix/"ClaudeTouchBar.app/Contents/MacOS/ClaudeTouchBar"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start it, now and whenever you log in:
        brew services start claude-touchbar

      Then turn on ClaudeTouchBar in System Settings > Privacy & Security > Accessibility.
      After an upgrade, macOS may need you to remove it from that list and add it again.

      Before uninstalling, disconnect it from Claude Code:
        #{opt_prefix}/ClaudeTouchBar.app/Contents/MacOS/ClaudeTouchBar --disconnect
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"ClaudeTouchBar.app"
  end
end
