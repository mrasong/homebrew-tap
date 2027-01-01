cask "arto" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "be07470b80992e3096796beb46e8ce90e2e52eb43ef3a36b4b6b9c54cb8af519",
         intel: "24e3491d4a8f493f6940a31328f0e4b81dc816c9450d0badf02902b93394f9f4"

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
