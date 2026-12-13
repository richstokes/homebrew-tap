cask "noodle" do
  version "0.1.8"
  sha256 "8fa0fc401fff02f33c351537721c100c6929c2d7eb5d88eff672c34e565d3fab"

  url "https://github.com/richstokes/Noodle/releases/download/v#{version}/Noodle.dmg"
  name "Noodle"
  desc "Shows the key, tempo and scales for the song playing in Spotify or Apple Music"
  homepage "https://github.com/richstokes/Noodle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Noodle.app"

  zap trash: [
    "~/Library/Application Support/Noodle",
    "~/Library/Preferences/com.richstokes.noodle.plist",
  ]
end
