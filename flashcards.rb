class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.61/flashcards-darwin-arm64"
      sha256 "c89e38da0060aee81d9e1b4908d5d8612a774c6442ef6617a5974f5ead31666e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.61/flashcards-darwin-amd64"
      sha256 "7113c4e8947cc169a96fb904f8e9eab1b91b302d5e161b7e9d6689749e697c17"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
