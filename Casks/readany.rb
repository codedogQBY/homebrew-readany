cask "readany" do
  version "1.4.0"

  on_arm do
    sha256 "2bc0248f38332429979b6536143e1af053e6faf9aa595db6be7194581d105dcb"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "4319ae1539880b4253ff445b6dc2cf65b2e6a1f46a9369800c73a38a2a1587a5"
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
