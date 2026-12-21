# visualfusion Homebrew Tap

Official Homebrew Cask tap for native macOS apps by [visualfusion](https://www.visualfusion.de/en).

## Available Casks

| Cask | Description | Requirements | Website |
| --- | --- | --- | --- |
| `projectpulse` | Lightweight native macOS Git dashboard | macOS 26+ (Tahoe) | [visualfusion.de/projectpulse](https://www.visualfusion.de/en/projectpulse) |

## Installation & Usage

Install directly (Homebrew taps `visualfusion/tap` automatically):

```bash
brew install --cask visualfusion/tap/projectpulse
```

Update to the latest release:

```bash
brew upgrade --cask projectpulse
```

Uninstall the app:

```bash
brew uninstall --cask projectpulse
```

Uninstall and remove preferences, caches, and saved state:

```bash
brew uninstall --cask --zap projectpulse
```

## Security & Auto-Updates

- All `.dmg` releases are **Developer ID signed**, **Apple notarized**, and verified by **SHA-256** checksum.
- Apps include **Sparkle 2** auto-updates served directly from `https://www.visualfusion.de/projectpulse/appcast.xml`.

## Links

- [ProjectPulse](https://www.visualfusion.de/en/projectpulse)
- [visualfusion](https://www.visualfusion.de/en)
- [Report a Cask Issue](https://github.com/visualfusion/homebrew-tap/issues)
