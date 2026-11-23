cask "nightowl" do
  version "0.6.3"
  sha256 "d4d756ae51a9f5fe1f5a297b04ed7ab0719d591acffed20fbaf51ac7e8988302"

  url "https://github.com/dwyi84/NightOwl/releases/download/v#{version}/NightOwl-#{version}.zip"
  name "NightOwl"
  desc "Menu bar utility that prevents idle sleep"
  homepage "https://github.com/dwyi84/NightOwl"

  livecheck do
    url "https://github.com/dwyi84/NightOwl"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NightOwl.app", target: "~/Applications/NightOwl.app"

  zap trash: [
    "~/Library/Preferences/com.nightowl.NightOwl.plist",
    "~/Library/Saved Application State/com.nightowl.NightOwl.savedState",
  ]

  caveats <<~EOS
    NightOwl is signed with a local certificate and is not notarized by Apple,
    so Gatekeeper blocks the first launch. Right-click NightOwl.app and choose
    "Open", or run:
      xattr -dr com.apple.quarantine "#{Dir.home}/Applications/NightOwl.app"
  EOS
end
