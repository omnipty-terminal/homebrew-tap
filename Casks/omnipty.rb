cask "omnipty" do
  version "0.10.2"
  sha256 "e0a0133e1fa2d42cb09904aa50b314287996c7ecb95c4e7a5336677283718a82"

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
