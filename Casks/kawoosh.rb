cask "kawoosh" do
  version "1.3.0"
  sha256 "e0763a414474828ccd5788a509911b35283e1e3a7d64725d1024e4953ba9100f"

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
