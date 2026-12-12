class Godns < Formula
  desc "GoDNS is a self-hosted dynamic DNS (DDNS) client with multi-provider support and a built-in web panel."
  homepage "https://github.com/TimothyYe/godns"
  license "Apache-2.0"
  version "3.4.8"

  on_macos do
    on_arm do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.8/godns_3.4.8_darwin_arm64.tar.gz"
      sha256 "cad0abbc532cfd619a11f3410e2e4641d8225828575928ee74566e0ba437ba42"
    end

    on_intel do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.8/godns_3.4.8_darwin_amd64.tar.gz"
      sha256 "40dea46ec3104890b3f57e7b8531e063ebcc9eea80eaf84b90a376ccc161efae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.8/godns_3.4.8_linux_arm64.tar.gz"
      sha256 "04ae6dc4f0f155a86b629587774e97cc5c5744e6045f64cf2b6610301b482857"
    end

    on_intel do
      url "https://github.com/TimothyYe/godns/releases/download/v3.4.8/godns_3.4.8_linux_amd64.tar.gz"
      sha256 "dd08ff79313a722e3e5fd2abe7c32d42a9cf8b2404f9fa8c32d40d75f1cf44b4"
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
