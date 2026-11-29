cask "readany" do
  version "1.3.7"

  on_arm do
    sha256 "f764dc4a4627af27baa4fdb270021bb8cc327954bbd37819bd0ecf4da3df5e5a"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "a771f58ffdbd82ec3cdc40693ff74982ef3d86294375e73e69c65db267568e0e"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_x64.app.tar.gz"
  end

  name "ReadAny"
  desc "AI-powered cross-platform ebook reader"
  homepage "https://github.com/codedogQBY/ReadAny"

  app "ReadAny.app"

  zap trash: [
    "~/Library/Application Support/com.readany.app",
    "~/Library/Caches/com.readany.app",
    "~/Library/Preferences/com.readany.app.plist",
  ]
end
