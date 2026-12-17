class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.8/broomstick-v0.4.8-macos-arm64.tar.gz"
    sha256 "057a90b66b52f62a0b3fd9f0bd925560808d084c1d749f4915e8b11c9cf0fc60"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.8/broomstick-v0.4.8-macos-x86_64.tar.gz"
    sha256 "61e7a5212f53f94c8515a9bd12c4ebb7abd436a5a626416dee76169694f2bac1"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
