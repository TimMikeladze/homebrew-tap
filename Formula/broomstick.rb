class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.4/broomstick-v0.4.4-macos-arm64.tar.gz"
    sha256 "09094ced8c688eeaef33e6ef45c537602a78b8d1ba07625c0c62ca06f48e4321"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.4/broomstick-v0.4.4-macos-x86_64.tar.gz"
    sha256 "d837f030fb0a95ee0bc0047cf0e76290e9c073f03800294407caa9f9b5ec8044"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
