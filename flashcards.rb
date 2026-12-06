class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.22/flashcards-darwin-arm64"
      sha256 "2d8c99b872d02162080c3106c59df4b9117346de856dd7505db2a4342ce1b92c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.22/flashcards-darwin-amd64"
      sha256 "53dc740962aac5a915e6a50337105d4d7324ed7c5c4807ecf62f5e504fab1462"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
