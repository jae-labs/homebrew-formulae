class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.77/flashcards-darwin-arm64"
      sha256 "ad12ce5b6e1cee7e9b006c7409986d906a21b5b7048f4e0c55255f9074d2047f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.77/flashcards-darwin-amd64"
      sha256 "8de539d94fcda2009b606da16d958586a870727f491994bfc9b6e128a43af6f7"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
