class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/releases/download/v0.3.0/zoetrope-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "26b2acb53020b94135867b1ad917521c64469e3d9067ba37ed639abc7d0ab9fb"
  version "0.3.0"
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
