cask "readany" do
  version "1.3.4"

  on_arm do
    sha256 "52e93a930036ecb02cd65a3a7edc0e9b57418fb8f434121c432cfce61095484a"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "f806a2ce27d210f3e0185beaa3fa4a36ca9f02265c0a8196e25c383bafbd165b"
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
