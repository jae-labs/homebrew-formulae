class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.92/flashcards-darwin-arm64"
      sha256 "50f6bb9600036614e33a371b117f16e858647d00d452e8d24c1baa176ef8a6a8"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.92/flashcards-darwin-amd64"
      sha256 "6449a071fe87bd0fc66952e5230299151574199f8bd7532646cab60fc4cad49b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
