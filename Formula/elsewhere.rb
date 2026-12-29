class Elsewhere < Formula
  desc "Animated postcards for your terminal"
  homepage "https://github.com/thebenswift/ElsewhereCLI"
  version "0.1.0"
  depends_on :macos

  on_arm do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.0/elsewhere-aarch64-apple-darwin.tar.gz"
    sha256 "0b1bd298db7da327c4aa231f26c110bd13f13b6a7a07fb054b88423800e728f8"
  end

  on_intel do
    url "https://github.com/thebenswift/ElsewhereCLI/releases/download/v0.1.0/elsewhere-x86_64-apple-darwin.tar.gz"
    sha256 "6acad0eec0cdf9ae13a01bfb39a498d58f0bd5c92f0a5cb8aae7177e87fe411e"
  end

  def install
    bin.install "elsewhere"
  end

  test do
    assert_match "Elsewhere", shell_output("#{bin}/elsewhere --help")
  end
end
