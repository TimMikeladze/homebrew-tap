class Broomstick < Formula
  desc "Inspect disk usage and preview cleanup on macOS"
  homepage "https://github.com/TimMikeladze/broomstick"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.7/broomstick-v0.4.7-macos-arm64.tar.gz"
    sha256 "37ec6eedf5624a6685d25e9bad9dba747243092705f0a4c1aab9b1bc390e8786"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.7/broomstick-v0.4.7-macos-x86_64.tar.gz"
    sha256 "101bfdd46f935d4c56334a2e7df0af01404b0810be66b92163c561b8e3e459e1"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
  end
end
