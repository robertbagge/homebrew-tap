class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/releases/download/v0.4.0/zoetrope-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "1a86ddb993396749e9290e698e602a31517529fa004ba2097c5d34539ffcc882"
  version "0.4.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on "ffmpeg"

  def install
    bin.install "zoetrope"
  end

  test do
    assert_match "Convert .mov files", shell_output("#{bin}/zoetrope --help")
  end
end
