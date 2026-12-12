class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.72/flashcards-darwin-arm64"
      sha256 "1b64f3e711929c902d1093d6e2e0db997ac049743e36cb1b3bd3fbcec1c70ed7"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.72/flashcards-darwin-amd64"
      sha256 "aeb35982fc7168fbbdced5d502f63e905d38aa398d914fc98f786067daf5116a"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
