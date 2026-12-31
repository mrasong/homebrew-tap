cask "arto" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "cb7ff12ad4103859d1a4a72bc504c6b9c484f0a7687b768cce23f059fce7e586",
         intel: "03369fd7ba2ee10bda3d680a1ec2be6836a64c5164ba23988e82eb2229fd6f33"

  url "https://github.com/mrasong/arto/releases/download/v#{version}/Arto-#{version}-#{arch}.dmg"
  name "Arto"
  desc "Lightweight macOS menubar Cloudflare R2 image host with built-in CLI"
  homepage "https://github.com/mrasong/arto"

  depends_on macos: ">= :sequoia"

  app "Arto.app"
  binary "#{appdir}/Arto.app/Contents/MacOS/Arto", target: "arto"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Arto.app"]
  end

  zap trash: [
    "~/Library/Application Support/Arto",
    "~/Library/Preferences/com.mrasong.arto.plist",
  ]
end
