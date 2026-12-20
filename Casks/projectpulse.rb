cask "projectpulse" do
  version "1.1.0"
  sha256 "0a5a41c9656d04fd5e19d02a815387e61efe686dc9651a69eb1920bbcb6996ab"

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
