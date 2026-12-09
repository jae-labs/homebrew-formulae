class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.42/flashcards-darwin-arm64"
      sha256 "560be4cdb180a4d4c524ad1989203f2bf4b5b5b1e7b881d50218ab73881b4de9"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.42/flashcards-darwin-amd64"
      sha256 "21b31de008b40784d0b3b2243873d62e1b8c8213ed5aea6fd03c29d449d83ae0"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
