class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.50/flashcards-darwin-arm64"
      sha256 "ab5cb13ae126dfa557c7cc19b14cca4e627009dc5993271f8c60982313e4f293"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.50/flashcards-darwin-amd64"
      sha256 "e3c0e69fd6a97dc2b985c826c1936850ac787bf13f9996055566e8b251dbc313"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
