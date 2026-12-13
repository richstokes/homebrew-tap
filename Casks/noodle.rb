cask "noodle" do
  version "0.1.11"
  sha256 "d35350ae145dd4890fbe71e97ea16e6bba683f1078a1d7d6cfce4d22156c7a12"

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
