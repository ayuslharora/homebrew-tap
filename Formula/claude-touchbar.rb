class ClaudeTouchbar < Formula
  desc "Claude Code on the MacBook Pro's Touch Bar"
  homepage "https://github.com/ayuslharora/ClaudeTouchBar"
  url "https://github.com/ayuslharora/ClaudeTouchBar/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "8fe8fc97ff565d8dffa005c21251032776af430de28710f6ff1abb1df6a90669"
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

      Then turn on Claude Touch Bar in System Settings > Privacy & Security > Accessibility.
      After an upgrade, macOS may need you to remove it from that list and add it again.

      Before uninstalling, disconnect it from Claude Code:
        #{opt_prefix}/ClaudeTouchBar.app/Contents/MacOS/ClaudeTouchBar --disconnect
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"ClaudeTouchBar.app"
  end
end
