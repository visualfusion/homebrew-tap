cask "projectpulse" do
  version "1.2.3"
  sha256 "c013ec16c0b4fd3da21924ae4af64fce5a885a480e0acd710f5689c4ab1c9106"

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
