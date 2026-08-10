cask "klef" do
  version "0.4.4"
  sha256 "8b378f05b8e6046e2ebe3f515335df8af1d0315bea036021a2b44d40272185d8"

  url "https://github.com/slewinus/klef/releases/download/v#{version}/klef-gui-v#{version}-aarch64-apple-darwin.dmg"
  name "klef"
  desc "Local-first vault for API keys (CLI + macOS menu bar app)"
  homepage "https://github.com/slewinus/klef"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "klef.app"

  # The CLI binary lives inside the .app bundle so a single `brew install
  # slewinus/tap/klef` ships both the menu bar GUI and the `klef` command
  # on $PATH. Path inside the bundle: Resources/cli-bundle/klef.
  binary "#{appdir}/klef.app/Contents/Resources/cli-bundle/klef"

  # Signed with a Developer ID and notarized by Apple since 0.4.4, so no
  # quarantine workaround is needed:
  #   spctl -a -vv /Applications/klef.app
  #   → accepted, source=Notarized Developer ID
  caveats <<~EOS
    The menu bar icon appears at the top right; the popover also opens with
    ⌘⇧K. The CLI is on $PATH as `klef`.
  EOS

  zap trash: [
    "~/Library/Application Support/klef",
    "~/Library/Preferences/com.slewinus.klef-gui.plist",
    "~/Library/Saved Application State/com.slewinus.klef-gui.savedState",
  ]
end
