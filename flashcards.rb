class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.101/flashcards-darwin-arm64"
      sha256 "ff66bccfb9b58b456a8bb8909ef47db9ee07f776246bff01841197a33abb2f0c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.101/flashcards-darwin-amd64"
      sha256 "8a464b8073d6ec98ea8a981e9d30f533d9364163b30be0bf08189f23eeb61a99"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
