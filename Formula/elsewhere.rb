class Elsewhere < Formula
  desc "Animated postcards for your terminal"
  homepage "https://github.com/thebenswift/ElsewhereCLI"
  version "0.1.1"
  depends_on :macos

  on_arm do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.1/elsewhere-aarch64-apple-darwin.tar.gz"
    sha256 "23827413067e0aadad86084d2da9dfa50862065b4427f1d6af1481f2cb24804e"
  end

  on_intel do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.1/elsewhere-x86_64-apple-darwin.tar.gz"
    sha256 "c852f61355d3b4be45b4af32c54e36c49efe61ca7b384bd0fab7f143e7315a5e"
  end

  def install
    bin.install "elsewhere"
  end

  test do
    assert_match "Elsewhere", shell_output("#{bin}/elsewhere --help")
  end
end
