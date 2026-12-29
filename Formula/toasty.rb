class Toasty < Formula
  desc "Set your Mysa thermostats from the terminal"
  homepage "https://github.com/fharper/toasty"
  url "https://github.com/fharper/toasty/archive/refs/tags/1.0.0.tar.gz"
  sha256 "53b64f669150d68dbd00e878fab85fe588922037c7a077046f3dd131c1eb1fe4"
  license "Unlicense"

  depends_on :macos
  depends_on "node"

  def install
    libexec.install "toasty.js", "package.json"
    bin.install_symlink libexec/"toasty.js" => "toasty"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/toasty nope 2>&1", 1)
  end
end
