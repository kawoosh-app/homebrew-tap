cask "kawoosh" do
  version "1.2.0"
  sha256 "43e3ab7d9bd915354353c6ca250ec5e8dee9112ae16c46c8b48d174d697b291c"

  url "https://downloads.kawoosh.app/releases/Kawoosh-#{version}.dmg"
  name "Kawoosh"
  desc "Dual-pane file manager with Docker, S3, SFTP and Git"
  homepage "https://kawoosh.app/"

  livecheck do
    url "https://downloads.kawoosh.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Kawoosh.app"
  binary "#{appdir}/Kawoosh.app/Contents/Resources/kawoosh"

  zap trash: [
    "~/Library/Application Support/Kawoosh",
    "~/Library/Caches/com.agpsoft.Kawoosh",
    "~/Library/HTTPStorages/com.agpsoft.Kawoosh",
    "~/Library/Preferences/com.agpsoft.Kawoosh.plist",
    "~/Library/Saved Application State/com.agpsoft.Kawoosh.savedState",
    "~/Library/WebKit/com.agpsoft.Kawoosh",
  ]
end
