class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.108/flashcards-darwin-arm64"
      sha256 "3ffa9109364a09b1a1afafec5a39c291e53488585d0ded960c1e02e4442b7a2c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.108/flashcards-darwin-amd64"
      sha256 "0ea660136f4b2bdf3966d2b9dec1b216859ac306ef500a3c31637a01142c0439"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
