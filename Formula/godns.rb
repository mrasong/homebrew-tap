class Godns < Formula
  desc "GoDNS is a self-hosted dynamic DNS (DDNS) client with multi-provider support and a built-in web panel."
  homepage "https://github.com/TimothyYe/godns"
  license "Apache-2.0"
  version "3.4.7"

  on_macos do
    on_arm do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.7/godns_3.4.7_darwin_arm64.tar.gz"
      sha256 "388af17db370404612212034f1a8e1be9238725a7ced92b2ec70d1f61bb90fc2"
    end

    on_intel do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.7/godns_3.4.7_darwin_amd64.tar.gz"
      sha256 "42878f0e6277d5d802d38aa42b1b7c04662ea27000b4df0a01134455087df795"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.7/godns_3.4.7_linux_arm64.tar.gz"
      sha256 "7dfb805b12fdaaad9f274c06eedc29079410c00cf91a0d67917d4b33e2cdf0b1"
    end

    on_intel do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.7/godns_3.4.7_linux_amd64.tar.gz"
      sha256 "f1a523f5fd1bf03e528d4cd005ae763dbbad19412f262ebdc4950157b6ca01ee"
    end
  end

  def install
    bin.install "godns"
  end

  service do
    run [opt_bin/"godns", "-c", etc/"godns.yaml"]
    keep_alive true
    error_log_path var/"log/godns.log"
    log_path var/"log/godns.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/godns -h")
  end
end
