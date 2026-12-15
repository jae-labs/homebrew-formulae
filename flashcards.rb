class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.104/flashcards-darwin-arm64"
      sha256 "d4085124a1fe3570e9545859ab0fc0cdacf935bacc1ea2031eb4e19d2fdbe348"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.104/flashcards-darwin-amd64"
      sha256 "b54c3373df6f64b6d590ae7fde7ca3a5dcb66714b4965d9611e77440681e81ba"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
