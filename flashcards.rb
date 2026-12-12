class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.75/flashcards-darwin-arm64"
      sha256 "d64afc757f4d0faa696e045700dffa2c6eec66ea270515da13c3dca6bf38435c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.75/flashcards-darwin-amd64"
      sha256 "287e93187bb0a07cd67cdfb82cd9caa12143cf11d4fcdf838384582012915a4b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
