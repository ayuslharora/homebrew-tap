class WhatsappTouchbar < Formula
  desc "WhatsApp on the MacBook Pro's Touch Bar"
  homepage "https://github.com/ayuslharora/whatsapp-touchbar"
  url "https://github.com/ayuslharora/whatsapp-touchbar/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "72b4bc4ce002e15af340e2f5ab29b88585354e57f3352ce0b16ad0673b24fe94"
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
