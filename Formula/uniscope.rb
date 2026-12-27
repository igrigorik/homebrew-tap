class Uniscope < Formula
  desc "Read-only flight recorder and differential-diagnosis CLI for UniFi WiFi"
  homepage "https://github.com/igrigorik/uniscope"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/igrigorik/uniscope/releases/download/v1.1.0/uniscope-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6937f2292b758ec61595bf85c750d3cb6b98934b6ece9c2ceb39e86b154b463d"
    else
      url "https://github.com/igrigorik/uniscope/releases/download/v1.1.0/uniscope-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "4471b569eac18af833acc497976923f3c177ccea7cb15d2c3b02a107d479f56c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/igrigorik/uniscope/releases/download/v1.1.0/uniscope-v1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b41f321c55cfa9273a1bdf6864ca6359ec825784addbdc74a05d7eada77ac2eb"
    else
      url "https://github.com/igrigorik/uniscope/releases/download/v1.1.0/uniscope-v1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12af8fd853856847e42e56fcb5396bfab777c97c4a9f08ed4a42852d7a9fd189"
    end
  end

  def install
    bin.install "uniscope"
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uniscope --version")
  end
end
