class Redquit < Formula
  desc "Make the red close button quit the app when its last window closes"
  homepage "https://github.com/ayuslharora/RedQuit"
  url "https://github.com/ayuslharora/RedQuit/archive/refs/tags/v1.1.tar.gz"
  sha256 "58431d4aba9133c1e76e9d2c92b72ee808a732da9c631f2c301e7e2fbd41ac0f"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "build"
    prefix.install "build/RedQuit.app"
  end

  service do
    run opt_prefix/"RedQuit.app/Contents/MacOS/RedQuit"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start it, now and whenever you log in:
        brew services start redquit

      Then turn on RedQuit in System Settings > Privacy & Security > Accessibility.
      After an upgrade, macOS may need you to remove it from that list and add it again.
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"RedQuit.app"
  end
end
