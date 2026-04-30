class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/releases/download/v0.5.0/zoetrope-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "7702e53e1ffbb7a4591dc0ee641245d66be6d955a00536c47b65e1a785a5726a"
  version "0.5.0"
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
