class WhatsappTouchbar < Formula
  desc "WhatsApp on the MacBook Pro's Touch Bar"
  homepage "https://github.com/ayuslharora/whatsapp-touchbar"
  url "https://github.com/ayuslharora/whatsapp-touchbar/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "05f3da6091d56511e3eb158216d16afbd87dd1cf35fd5c18aaa030f228eeb639"
  license "MIT"

  depends_on macos: :tahoe

  def install
    system "make", "all"
    prefix.install "build/WhatsAppTouchBar.app"

    # macOS opens the app when WhatsApp opens, and the app quits with it. Homebrew's own
    # service file can't do that, so this uses the project's. It needs the real home folder.
    require "etc"
    inreplace "agent.plist" do |s|
      s.gsub! "dev.local.WhatsAppTouchBar.opener", "homebrew.mxcl.whatsapp-touchbar"
      s.gsub! "@HOME@/Applications", opt_prefix.to_s
      s.gsub! "@HOME@", Etc.getpwuid.dir
    end
    prefix.install "agent.plist" => "homebrew.mxcl.whatsapp-touchbar.plist"
  end

  service do
    name macos: "homebrew.mxcl.whatsapp-touchbar"
  end

  def caveats
    <<~EOS
      Let it open whenever WhatsApp opens:
        brew services start whatsapp-touchbar

      Then open WhatsApp, and turn on WhatsAppTouchBar in
      System Settings > Privacy & Security > Accessibility.
      After an upgrade, macOS may need you to remove it from that list and add it again.
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"WhatsAppTouchBar.app"
  end
end
