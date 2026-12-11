class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.54/flashcards-darwin-arm64"
      sha256 "5beb566641f32e74fa4cea21c69f08055d8fb7312a21732c58d70e6b4692ca59"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.54/flashcards-darwin-amd64"
      sha256 "fb04b11f7bc868e64ef37643d7042a8727d340b76d27c75af6f5dab60ffa79bb"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
