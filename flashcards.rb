class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.103/flashcards-darwin-arm64"
      sha256 "9702f2e18c067002203975bb25f5e04873ab2a5a3f51d5df0070597663ad3792"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.103/flashcards-darwin-amd64"
      sha256 "da27850d421d55bc74abe47b44c58417e8ec8f0b7e7d5d3a05cce37ca4c03dbe"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
