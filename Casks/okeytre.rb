cask "okeytre" do
  version "0.4.6"
  sha256 "cda226de849bb640021b416cc76e37299ec32109f967a49eb81442b024f8a874"

  url "https://github.com/lnson/OKeyTreIME/releases/download/macos-v#{version}/OKeyTre-v#{version}.pkg",
      verified: "github.com/lnson/OKeyTreIME/"
  name "ÔKêyTre"
  name "OKeyTre"
  desc "Fast, lightweight, open-source Vietnamese input method (IME) supporting Telex, VNI, and VIQR"
  homepage "https://lnson.github.io/OKeyTreIME/"

  livecheck do
    url :url
    regex(/^macos-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :sonoma"

  pkg "OKeyTre-v#{version}.pkg"

  uninstall quit:    "com.okeytre.inputmethod.OKeyTre",
            pkgutil: "com.okeytre.inputmethod.OKeyTre.pkg"

  zap trash: "~/Library/Preferences/com.okeytre.inputmethod.OKeyTre.plist"

  caveats <<~EOS
    After installing or upgrading ÔKêyTre, enable it in:
      System Settings -> Keyboard -> Text Input -> Input Sources -> Edit -> (+) -> Vietnamese -> ÔKêyTre

    You may need to log out and log back in once for macOS to register the new Input Method.
  EOS
end
