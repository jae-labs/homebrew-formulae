class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.74/flashcards-darwin-arm64"
      sha256 "86db66884fda2f466114e7dd11c6dc643a68126b9d9f8689a9920c376b2a82cc"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.74/flashcards-darwin-amd64"
      sha256 "08f5e542c2ee98d4efdf4613fed931b4b9a5c6957e4a0c9ffda0a22dc6a7a774"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
