class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.19/flashcards-darwin-arm64"
      sha256 "ba756d1c8ea5f859d3d5be87abda36a1abc0c87199138dc12bc1a991547cac20"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.19/flashcards-darwin-amd64"
      sha256 "ec5a1f263c375c1ca7c8fd2daa0f0f9f019fe9eb99443e839cc6cf54b9543e92"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
