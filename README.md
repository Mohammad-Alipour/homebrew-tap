# Kimia Homebrew Tap

Official Homebrew Cask tap for [Kimia](https://github.com/Mohammad-Alipour/kimia).

```bash
brew install --cask mohammad-alipour/tap/kimia
```

Upgrade:

```bash
brew upgrade --cask mohammad-alipour/tap/kimia
```

## Notes

- Kimia is an independent, unofficial project and is not endorsed by Moonshot AI.
- Builds are Ad-hoc signed without an Apple Developer ID. On first launch, follow Apple's standard flow: **System Settings → Privacy & Security → Open Anyway** (never disable Gatekeeper). Verify checksums against the release's `SHA256SUMS.txt` and Ed25519-signed manifest.
- For Homebrew-managed installs, Kimia's in-app updater defers updates to Homebrew (`brew upgrade --cask mohammad-alipour/tap/kimia`).
