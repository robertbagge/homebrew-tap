class Zoetrope < Formula
  desc "Convert .mov files to high-quality gifs using ffmpeg"
  homepage "https://github.com/robertbagge/zoetrope"
  url "https://github.com/robertbagge/zoetrope/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "668eb67cfa287f268e91ca8ce5df84040cc54f3f0742bdb526eea7cff1d1256e"
  license "MIT"

  depends_on "rust" => :build
  depends_on "ffmpeg"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Convert .mov files", shell_output("#{bin}/zoetrope --help")
  end
end
