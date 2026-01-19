class Nilloc < Formula
  desc "Expose localhost to the internet"
  homepage "https://nilloc.io"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.0/nilloc-macos-arm64.tar.gz"
      sha256 "ab694cda43aba683e61ce31111af7fe4bdbe1d0201743baf76d795b50c603a74"
    end
    on_intel do
      url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.0/nilloc-macos-amd64.tar.gz"
      sha256 "0a4d861aa6ed4687855c5f1c8764be17d5682860f629fbc7faa2cb8f7208b867"
    end
  end

  on_linux do
    url "https://github.com/lewisvoncken/nilloc/releases/download/v1.0.0/nilloc-linux-amd64.tar.gz"
    sha256 "8eeebe827de336a0889658d54a5bad3e97c554d59bb78e7a2fc8b5012fc9d3ed"
  end

  def install
    bin.install "nilloc"
  end

  test do
    system "#{bin}/nilloc", "--help"
  end
end