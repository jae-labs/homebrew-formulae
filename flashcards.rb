class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.18/flashcards-darwin-arm64"
      sha256 "e5c26acd776277145fab6175fa09a08bc785ddd12e439f90d7d5e3496ce524a9"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.18/flashcards-darwin-amd64"
      sha256 "894c1e927fc3c419ba921f688685ae2fa6ba74b0169a5ae2bbd11198be75510c"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
