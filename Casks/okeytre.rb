cask "okeytre" do
  version "0.4.8"
  sha256 "98aee8250ee56a1e766ecff46d952e83a9b53cfb883d7a9533979c697bad4e2c"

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
