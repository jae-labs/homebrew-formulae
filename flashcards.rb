class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.49/flashcards-darwin-arm64"
      sha256 "cade1da7307e968c159de6513b4e0ce989c801ddc2f144f22c8ca00acecc3a68"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.49/flashcards-darwin-amd64"
      sha256 "a9fb1465531cdf12038bf1a99c33577abb68ee6b854c6870ec5d8ebe01b85c20"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
