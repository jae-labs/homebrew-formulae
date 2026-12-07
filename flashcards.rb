class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.31/flashcards-darwin-arm64"
      sha256 "30bbfabafe231c5f25a68b92d45b5a2962a5ef998d5fbeb6f6dd4602f6b32ab4"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.31/flashcards-darwin-amd64"
      sha256 "682e292e7834ea28d22821183418fd9d1cf7fec9451d741761f52ce769ee4329"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
