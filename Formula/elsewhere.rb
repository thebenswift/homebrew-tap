class Elsewhere < Formula
  desc "Animated postcards for your terminal"
  homepage "https://github.com/thebenswift/ElsewhereCLI"
  version "0.1.3"
  depends_on :macos

  on_arm do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.3/elsewhere-aarch64-apple-darwin.tar.gz"
    sha256 "0f298d69f2d8d5c60f7aa898139dda662ca286d359e9f185bfc799529c252bdf"
  end

  on_intel do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.3/elsewhere-x86_64-apple-darwin.tar.gz"
    sha256 "b3771efc687c0e2beab47df7a2f1c30ef85802b5be6f4818a50ffcde11e98ecc"
  end

  def install
    bin.install "elsewhere"
  end

  test do
    assert_match "Elsewhere", shell_output("#{bin}/elsewhere --help")
  end
end
