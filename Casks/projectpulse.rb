cask "projectpulse" do
  version "1.0.0"
  sha256 "12eee3f7649adae8350a8903294cca646ffb58140fb8702709ca34a043f58d11"

  url "https://www.visualfusion.de/projectpulse/ProjectPulse-#{version}.dmg"
  name "ProjectPulse"
  desc "Lightweight native macOS Git dashboard"
  homepage "https://www.visualfusion.de/projectpulse"

  livecheck do
    url "https://www.visualfusion.de/projectpulse/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "ProjectPulse.app"

  zap trash: [
    "~/Library/Caches/de.visualfusion.ProjectPulse",
    "~/Library/Preferences/de.visualfusion.ProjectPulse.plist",
    "~/Library/Saved Application State/de.visualfusion.ProjectPulse.savedState",
  ]
end
