cask "readany" do
  version "1.3.1"

  on_arm do
    sha256 "020ce9b2d0ff3d93f1e5043b2975c3f0f08cfb90012d81353ecdfa66081003ee"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "019b0c0cb99d9b238d95bc737308c8cc532f3f429134bfffe98abb55b60799d6"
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
