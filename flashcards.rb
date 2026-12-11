class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.59/flashcards-darwin-arm64"
      sha256 "79a3c59c05a6c34e90d3ba1a2ab34d57e33d279ecbbcd2813a972d04671d41c3"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.59/flashcards-darwin-amd64"
      sha256 "82cc0128fce6ffcadf7b1b107737c72011d254574b23c4f0d7aa57e2abf28f38"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
