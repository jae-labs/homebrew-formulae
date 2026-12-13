class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.93/flashcards-darwin-arm64"
      sha256 "c4ab225b8fc2e6fa4f1b39694861c9a444659213de6e7d0cc3020fe46f7d3285"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.93/flashcards-darwin-amd64"
      sha256 "7beb06ee26b43c4b6a8633d80e6eb45a2ba0e87752da171220a1d30acd38ffc8"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
