class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.44/flashcards-darwin-arm64"
      sha256 "613ec9bec36fbb7c4da93a1841e39e390e0f7190c453b29c7fe6e875721a071e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.44/flashcards-darwin-amd64"
      sha256 "2003fcf92bc43911e1e8191bffd874bc14b0f7751dbd665978d7943631e61770"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
