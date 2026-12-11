class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.51/flashcards-darwin-arm64"
      sha256 "63da77dc257bc812362aca62a9f181c9bfbfe49d5be4f0551c4e276620d2014e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.51/flashcards-darwin-amd64"
      sha256 "8838fb70443dca7ada3b48701519e6e8502fd7850550eed5d965299630ae6109"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
