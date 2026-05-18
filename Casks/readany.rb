cask "readany" do
  version "1.3.0"

  on_arm do
    sha256 "f7f0d6fab37c9f05accff5ae0602e95a7eed364bc79264135b64a0c3d92de6e3"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "8327f026fd061258954634cc5df1ce4a16f2f6bd2bffa0cade841e10523b25d4"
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
