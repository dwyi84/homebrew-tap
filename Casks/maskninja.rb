cask "maskninja" do
  version "0.1.0"
  sha256 "ed85d7c6c4d8c4ee5e5e8b2dc611e9e306ab65966d995e5ca5388af1dc7e2616"

  url "https://github.com/dwyi84/MaskNinja/releases/download/v#{version}/MaskNinja-#{version}.zip"
  name "MaskNinja"
  desc "Irreversible PDF redaction app for macOS — Search & Replace before sharing with AI"
  homepage "https://github.com/dwyi84/MaskNinja"

  livecheck do
    url "https://github.com/dwyi84/MaskNinja"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MaskNinja.app", target: "~/Applications/MaskNinja.app"

  zap trash: [
    "~/Library/Application Support/MaskNinja",
    "~/Library/Preferences/com.melissasoft.MaskNinja.plist",
    "~/Library/Saved Application State/com.melissasoft.MaskNinja.savedState",
  ]

  caveats <<~EOS
    MaskNinja is signed ad-hoc and is not notarized by Apple, so Gatekeeper
    blocks the first launch. Right-click MaskNinja.app and choose "Open", or run:
      xattr -dr com.apple.quarantine "#{Dir.home}/Applications/MaskNinja.app"
  EOS
end
