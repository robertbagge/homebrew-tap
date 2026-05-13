class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/releases/download/v0.6.0/zoetrope-v0.6.0-aarch64-apple-darwin.tar.gz"
  sha256 "13a7e0d70b709a5eebfb4058cf18bb0ae9b7203b9beffc360f609b7f9eedcc3d"
  version "0.6.0"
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
