cask "omnipty" do
  version "0.9.1"
  sha256 "76c8ac9912e3597acaf8b73a6c08728dc0ee728323b8516b3111127d6593b6e2"

  url "https://downloads.omnipty.com/omnipty/#{version}/OmniPTY-#{version}.dmg"
  name "OmniPTY"
  desc "GPU-rendered terminal emulator written in Rust"
  homepage "https://omnipty.com/"

  auto_updates true
  depends_on macos: :monterey

  app "OmniPTY.app"

  zap trash: [
    "~/.config/omnipty",
    "~/.cache/omnipty",
    "~/Library/Application Support/dev.bobbycoleman.omnipty",
    "~/Library/Caches/dev.bobbycoleman.omnipty",
    "~/Library/Preferences/dev.bobbycoleman.omnipty.plist",
    "~/Library/Saved Application State/dev.bobbycoleman.omnipty.savedState",
  ]
end
