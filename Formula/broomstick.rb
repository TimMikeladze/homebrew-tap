class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.2/broomstick-v0.4.2-macos-arm64.tar.gz"
    sha256 "89cac79ae4927c022a645c05f88b11abace769571c4cf5d5da472cd6bb9a657b"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.2/broomstick-v0.4.2-macos-x86_64.tar.gz"
    sha256 "3c6a9b6975430483fba11314e699aef8431654b031fb01ce35f86951d8f53cab"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
