class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.28/flashcards-darwin-arm64"
      sha256 "1ba10b3374103bc2939d45579f43fbb156dd996060b2b0d7443dfd448c0dc0a1"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.28/flashcards-darwin-amd64"
      sha256 "c9fa226a460cabe7f667a5b9aa5a3198090646e6590730126f5ac4cc19881e17"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
