cask "readany" do
  version "1.3.0"

  on_arm do
    sha256 "cec9310cccc3a461ad6cf98046d92109f5fc24fa4f62ae8090d99d929c61eb49"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "5d51203601b2f743dadab41bf10eaa374acfc5885b6541615b1746b8a3d7233b"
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
