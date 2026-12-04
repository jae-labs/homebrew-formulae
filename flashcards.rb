class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.15/flashcards-darwin-arm64"
      sha256 "9778f13916fc9c6b235b9e790473c2045a4c247685ee123be84a3f1bf8b23cac"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.15/flashcards-darwin-amd64"
      sha256 "8f13657d217af5afaa55e45c7e2c8cf36a10eea3c5e5fef4ce24d50324790d98"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
