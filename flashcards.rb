class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.43/flashcards-darwin-arm64"
      sha256 "b932e286aadcd150c0e9370bddf09148a5b3b3636f67b9849f724d7e3d9233cd"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.43/flashcards-darwin-amd64"
      sha256 "0fe310589aab458e1deab1c32da95d0094f4657ae3912c61414f4cabd7da3d31"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
