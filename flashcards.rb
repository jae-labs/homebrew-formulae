class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.38/flashcards-darwin-arm64"
      sha256 "24e1ec5bf6418a6978e4546df915b5abcf3d815406c4953291751488406772ef"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.38/flashcards-darwin-amd64"
      sha256 "f534bc866cd03acb2f024901debc8e305548aace80733b0f4e569df323b2c1bd"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
