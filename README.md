# slewinus/homebrew-tap

Homebrew tap for [klef](https://github.com/slewinus/klef) and other tools.

## Install

Homebrew refuses to load formulae *and* casks from third-party taps until you
trust the tap, so the trust step is not optional:

```bash
brew tap slewinus/tap
brew trust slewinus/tap
```

Then pick a channel:

```bash
brew install klef          # CLI only — macOS (Intel + Apple Silicon) and Linux
brew install --cask klef   # macOS menu bar GUI + the CLI bundled inside the .app
```

`brew install klef` resolves to the **formula** (CLI). The cask needs the
explicit `--cask` flag because both share the `klef` token.

### Cask caveats

The cask is Apple Silicon only and is not yet codesigned with an Apple
Developer ID, so macOS quarantines it on first launch:

```bash
xattr -dr com.apple.quarantine /Applications/klef.app
```

Signing and notarization are tracked in
[slewinus/klef#123](https://github.com/slewinus/klef/issues/123).

## No Homebrew?

```bash
cargo install klef
```
