cask "noodle" do
  version "0.1.16"
  sha256 "994aecfb74307adc89b7736501f62a57da83dd4c1526d7edebc5e1ac393cacd4"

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
