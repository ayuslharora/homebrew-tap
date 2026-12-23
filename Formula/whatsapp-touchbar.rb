class WhatsappTouchbar < Formula
  desc "WhatsApp on the MacBook Pro's Touch Bar"
  homepage "https://github.com/ayuslharora/whatsapp-touchbar"
  url "https://github.com/ayuslharora/whatsapp-touchbar/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "3764744581432087a72ee6f316aa7907e47ed89230b0e3a843e40137f1384ada"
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
