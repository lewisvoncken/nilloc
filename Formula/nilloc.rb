class Nilloc < Formula
  desc "Expose localhost to the internet"
  homepage "https://nilloc.io"
  version "1.0.1"

  on_macos do
    on_arm do
      url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.1/nilloc-macos-arm64.tar.gz"
      sha256 "dc65ad7fb550a307916c4d84208586da89b685ce37e42d6cd83d835499122382"
    end
    on_intel do
      url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.1/nilloc-macos-amd64.tar.gz"
      sha256 "1caaef8df9203f91eb633867d0fcbcd49939cf625f34aeed01ab34ccf6060061"
    end
  end

  on_linux do
    url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.1/nilloc-linux-amd64.tar.gz"
    sha256 "6a1bccb773d4a6135fca9bddf7917c8a72f1489c783365cbfbb7bd431b3a8687"
  end

  def install
    bin.install "nilloc"
  end

  test do
    system "#{bin}/nilloc", "--help"
  end
end