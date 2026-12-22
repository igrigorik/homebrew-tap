class Uniscope < Formula
  desc "Read-only flight recorder and differential-diagnosis CLI for UniFi WiFi"
  homepage "https://github.com/igrigorik/uniscope"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/igrigorik/uniscope/releases/download/v1.0.0/uniscope-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "d0ac36a011c29381abd5921789c1c6772a6fe4b5cd30646cd49e17fda6ee6c79"
    else
      url "https://github.com/igrigorik/uniscope/releases/download/v1.0.0/uniscope-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "2408e356e48d4d9f3f903c3405c1b781f5b252b405ea992b69620f983c4d0487"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/igrigorik/uniscope/releases/download/v1.0.0/uniscope-v1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1401077ec7b7245676ca46311609f6d82cda93347020e6e28924ace2f167b0fe"
    else
      url "https://github.com/igrigorik/uniscope/releases/download/v1.0.0/uniscope-v1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af2b264ef6e9d610a2ff4879a2c0d8445cde6d26076c8965b9fc74c6ae839b30"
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
