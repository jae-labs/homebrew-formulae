class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.13/flashcards-darwin-arm64"
      sha256 "b206a3c1081c2a6a37462eb91c0e4e9cd69122a7b1b6a862c6f2118f581a8b4e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.13/flashcards-darwin-amd64"
      sha256 "63f107040fd31acf1f2398cbaa9bdfa857288dd6773fce1d573c1b0efb7861ee"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
