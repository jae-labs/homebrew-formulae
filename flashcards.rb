class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.81/flashcards-darwin-arm64"
      sha256 "c235acd770df2b44c64ecfb87145b7cc529a84dee27627fdf1668b4938301f44"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.81/flashcards-darwin-amd64"
      sha256 "7489c1256dbda761da09df15f91a07b0772e6f5b032c56919f06068d4e4a72d0"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
