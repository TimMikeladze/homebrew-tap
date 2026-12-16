class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.5/broomstick-v0.4.5-macos-arm64.tar.gz"
    sha256 "fa4de58f2a1a5ce6a95e26b3996cfe248ad5fcb9026d9476198efb183dfb9a3c"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.5/broomstick-v0.4.5-macos-x86_64.tar.gz"
    sha256 "8cdba98944a169097ffffd937b78234b25dc9638a043abc3544c9a63f57472ae"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
