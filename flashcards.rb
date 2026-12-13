class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.98/flashcards-darwin-arm64"
      sha256 "0ceae7fb47c17acf3cbc4edd5b5a9fc29268b2b3bb444ef0b02154f8c9bc105b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.98/flashcards-darwin-amd64"
      sha256 "c46452b2ade4f5dc661d87ea846decc960af1482ac1f0b2734a5f3ea4bf5ca45"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
