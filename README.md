# homebrew-tap

Homebrew tap for [Dictator](https://github.com/itndot/dictator) — offline voice dictation for macOS (press a key, speak, the text lands in the active field).

```sh
brew install --cask itndot/tap/dictator
```

- Requires macOS 15 (Sequoia) or newer. The app is signed with a Developer ID and notarized by Apple.
- Dictator updates itself (Sparkle), so `brew upgrade` is optional; both ways end up with the same version.
- Remove completely: `brew uninstall --cask --zap dictator`.

The cask is updated automatically by the release script of the main repository.
