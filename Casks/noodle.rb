cask "noodle" do
  version "0.1.20"
  sha256 "88dcd37ed2a136ba59c49863681deae5b730e5ee6ac78c1f610a29a7db38c77a"

  url "https://github.com/richstokes/Noodle/releases/download/v#{version}/Noodle.dmg"
  name "Noodle"
  desc "Shows the key, tempo and scales for the song playing in Spotify or Apple Music"
  homepage "https://github.com/richstokes/Noodle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Noodle.app"

  zap trash: [
    "~/Library/Application Support/Noodle",
    "~/Library/Preferences/com.richstokes.noodle.plist",
  ]
end
