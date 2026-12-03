class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  version "0.0.12"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.12/flashcards-darwin-arm64"
      sha256 "bd640f34be9c4effd01a7404ddb845aa31a578bec39c66b7969c172b96074de5"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.12/flashcards-darwin-amd64"
      sha256 "66cc21b8b447a628e6a21c85916085e3a7b1034ae8cc8abce2e154e0ccbafd08"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
