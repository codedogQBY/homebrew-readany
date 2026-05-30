cask "readany" do
  version "1.3.2"

  on_arm do
    sha256 "3f3bbacb32170b6ed5900d75dcd6a4c0947d94bd99b4b9e7991ededdd71be4b0"
    url "https://github.com/codedogQBY/ReadAny/releases/download/v#{version}/ReadAny_aarch64.app.tar.gz"
  end

  on_intel do
    sha256 "24e1d4a8b5a780a52124531d8872381861a386bcbfa35ebf0972c81debbb958d"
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
