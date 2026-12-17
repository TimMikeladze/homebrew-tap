class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"
  license "MIT"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.9/broomstick-v0.4.9-macos-arm64.tar.gz"
    sha256 "731e1782c7d48855e054bf40b99e697e0e4a5aa76a089cd97e25fd7d3f9c5277"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.9/broomstick-v0.4.9-macos-x86_64.tar.gz"
    sha256 "a785a8bdc65bd6dbebfcd375e04e0d756cdb7adf6e134f98dffab39e4f4f3f19"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
