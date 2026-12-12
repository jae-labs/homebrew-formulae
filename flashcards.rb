class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.70/flashcards-darwin-arm64"
      sha256 "41011a43e6f820b96fa7ef40a16ede469a69c5176301c91049a82bb185ec0a45"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.70/flashcards-darwin-amd64"
      sha256 "0f0a376d7ca0f2b4d5179ec94c0e5dddd615ab92d0d6b0298c5ac35ea2245fb5"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
