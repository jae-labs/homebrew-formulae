class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.46/flashcards-darwin-arm64"
      sha256 "c563e5c2aa9e22e6b3cad41d0f08d95be536602882170aa0a851e71c6ba8660c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.46/flashcards-darwin-amd64"
      sha256 "ce22eaa0b2fdbe37cce46fc59ae25e09e5b5bf7726af6627602e6c5c65a38d8c"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
