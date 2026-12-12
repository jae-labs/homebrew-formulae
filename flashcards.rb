class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.88/flashcards-darwin-arm64"
      sha256 "4b1c7f7277e02c31692a7f3b78ce57b5e1a9b1e870043dd00387a7b511553285"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.88/flashcards-darwin-amd64"
      sha256 "6bb317aed9f2d053dc2410a1729fd4a15268027d4bb617f143d3a22e53bc6364"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
