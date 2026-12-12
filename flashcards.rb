class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.80/flashcards-darwin-arm64"
      sha256 "015a2cc2f5ff5567a76349944592de6cc723cc107ddf276aaa9dc32616091eb8"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.80/flashcards-darwin-amd64"
      sha256 "23cbe6413a6f27b6aa87f09662bd637004b12875b00ab9eb8e827bfb4652c9b4"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
