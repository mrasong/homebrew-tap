cask "arto" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "c46dbafd430c1f3d56762b9f2ceb98f9c5fb1792575fe3d618833876150feff3",
         intel: "013499a7e4090a57d2363ada457e12d952752959cbace22b13ff23447319938f"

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
