class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.71/flashcards-darwin-arm64"
      sha256 "416d07ac93dc1bb5e2695b573b0d84ad91c84646fffa15d55568c90ba50284d0"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.71/flashcards-darwin-amd64"
      sha256 "b5383fcb08569d342d630694c6fccb7dbf7556c674fccc6c2b99abb69865e9f9"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
