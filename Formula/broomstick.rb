class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.6/broomstick-v0.4.6-macos-arm64.tar.gz"
    sha256 "831b0aef92386247e932e1f5e337e6cbd5a51964e1e1f92970ac408cd40a6d30"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.6/broomstick-v0.4.6-macos-x86_64.tar.gz"
    sha256 "7aae18648a8d00390f49fa123a8bdb424009bb6b96dd8a1742f8ca5cc44b17ae"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
