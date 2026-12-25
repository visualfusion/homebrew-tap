cask "projectpulse" do
  version "1.2.2"
  sha256 "235cfe67652b396d1e9ca7e0d83234b8228ca33b3c05fea59a4ae4208188c3d7"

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
