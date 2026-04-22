class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/releases/download/v0.2.1/zoetrope-v0.2.1-aarch64-apple-darwin.tar.gz"
  sha256 "77079c46030e4309f873fc940d915a9f5b932edf38158b4c81ab42092963d281"
  version "0.2.1"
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
