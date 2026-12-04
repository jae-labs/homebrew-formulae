class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.20/flashcards-darwin-arm64"
      sha256 "328e2c1df6c0f1acdba65c3f42b87888f2aeea2b740f4b1786d9e441bd791eff"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.20/flashcards-darwin-amd64"
      sha256 "10146824e0f59f09a2a701fe5f42865832bec31d93f1966d5200099a11838293"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
