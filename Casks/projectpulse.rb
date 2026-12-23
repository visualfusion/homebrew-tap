cask "projectpulse" do
  version "1.2.0"
  sha256 "ab307fc5d0594f06efc312bc617f8616ceeec50071a4b215ab6e688a2d1d8256"

  url "https://www.visualfusion.de/projectpulse/ProjectPulse-#{version}.dmg"
  name "ProjectPulse"
  desc "Lightweight native macOS Git dashboard"
  homepage "https://www.visualfusion.de/projectpulse"

  livecheck do
    url "https://www.visualfusion.de/projectpulse/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "ProjectPulse.app"

  zap trash: [
    "~/Library/Caches/de.visualfusion.ProjectPulse",
    "~/Library/Preferences/de.visualfusion.ProjectPulse.plist",
    "~/Library/Saved Application State/de.visualfusion.ProjectPulse.savedState",
  ]
end
