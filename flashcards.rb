class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.41/flashcards-darwin-arm64"
      sha256 "cd4c8fcb5dbf3d6d0b2c49fa6f9c5bcf0dd363a49c527137a28370ad6f36f582"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.41/flashcards-darwin-amd64"
      sha256 "cb4a33cefb34eed09f6b7d9aec9f73e77f33521cab8b3c9bdb754237de11825b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
