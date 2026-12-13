class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.95/flashcards-darwin-arm64"
      sha256 "35a3b6b55ad0c0ce2ff499facdeb376d20e349a3a32b2bd480175a944c159e8c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.95/flashcards-darwin-amd64"
      sha256 "8586eef1fb0959429dea3e61181a35e65c0478bdbe4e2697381ab41312b774f9"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
