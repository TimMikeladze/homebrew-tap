class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.1/broomstick-v0.4.1-macos-arm64.tar.gz"
    sha256 "c6209c2bd15b288a49f7fe754bdf754351154c4e425314ceaa77fbeb5fc09c3e"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.1/broomstick-v0.4.1-macos-x86_64.tar.gz"
    sha256 "412b8b1e411f07eeef8cb89773e69a726eeb8eeefd3758de61fd093f3d98183a"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
