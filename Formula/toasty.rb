class Toasty < Formula
  desc "Set your Mysa thermostats from the terminal"
  homepage "https://github.com/fharper/toasty"
  url "https://github.com/fharper/toasty/archive/refs/tags/1.0.1.tar.gz"
  sha256 "6265b34c61097e19c904f5a590e3dcaba8bf4ce5a8b74c61c945eae3c20ea8d5"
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
