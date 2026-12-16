class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.3/broomstick-v0.4.3-macos-arm64.tar.gz"
    sha256 "0dbfb84c58a245caa2c6b6be214fb7f6ffae9587a1acf5e3391848f572852e0c"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.3/broomstick-v0.4.3-macos-x86_64.tar.gz"
    sha256 "a591c64b1b0282ae7cd0f7ac49c32dd95f887ebd95ef1402cde4a22fdcb59cdf"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
