class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.33/flashcards-darwin-arm64"
      sha256 "f41065550009a77fb0ec7267b1473ee68625d905ede5412c8bcc1de3b60dc285"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.33/flashcards-darwin-amd64"
      sha256 "d7ff2cc81eb33eeb1a4a0056fd4901dba75e404562aa6753b1c1e8c94a0d1ec7"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
