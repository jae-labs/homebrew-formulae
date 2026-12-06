class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.24/flashcards-darwin-arm64"
      sha256 "2ad292733464582b85804c5a55f00881d53e55de3fb2d5eeaba2a337a3ecc195"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.24/flashcards-darwin-amd64"
      sha256 "d9d66cf3bdedd225addf283b0ff4e11dccc99c7a1f973d26ce4b1548cc538c7f"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
