class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.0/broomstick-v0.4.0-macos-arm64.tar.gz"
    sha256 "14403fde22902fb4a91da0943ac6c73893c45e58ce4514a3b99f9b16ab086af7"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.0/broomstick-v0.4.0-macos-x86_64.tar.gz"
    sha256 "4fcedcd521aeb2c1316cd9e32a113e3271cd8986484306bfd19a1817f028e1d4"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
