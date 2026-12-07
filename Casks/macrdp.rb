cask "macrdp" do
  version "0.16.0"
  sha256 "d9ed5ba5ae8a7489ebd37e1f1258f3223b5cef731c0788a1e26b2d5075c7c8db"

  url "https://github.com/clintcan/macrdp/releases/download/v#{version}/macrdp-#{version}-usb.dmg"
  name "macrdp"
  desc "Native RDP server: connect from Windows Remote Desktop and FreeRDP clients"
  homepage "https://github.com/clintcan/macrdp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "macrdp.app"
  app "macrdpController.app"

  uninstall launchctl: "com.clintcan.macrdp",
            quit:      "com.clintcan.macrdp.controller"

  zap trash: [
    "~/Library/Application Support/macrdp",
    "~/Library/Logs/macrdp.err.log",
    "~/Library/Logs/macrdp.log*",
  ]

  caveats <<~EOS
    macrdpController is a menu-bar app: opening it shows no window, only a
    small display icon in the menu bar. Click it and choose
    "Start (first run sets up)" to store your Mac password in the Keychain
    and start the server at login.

    On first run, grant macrdp Screen Recording and Accessibility in
    System Settings > Privacy & Security.

    After upgrading, open macrdpController and choose Restart from its
    menu, so the server runs the new version with its updated launch
    settings (this drops any connected session).

    Optional features need a one-time admin install, which this cask doesn't do:
    smart-card redirection, the camera extension and the microphone driver.
    See https://github.com/clintcan/macrdp#documentation
  EOS
end
