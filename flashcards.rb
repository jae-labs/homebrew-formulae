class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.90/flashcards-darwin-arm64"
      sha256 "871e21db1db73a98a67324f440f08c9accd905422f46dc0a6586bf133c2720f1"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.90/flashcards-darwin-amd64"
      sha256 "19313a45f0bc38d9583f85b22dce714a4abf9fc86f1d82d49da651f8e6a692b7"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
