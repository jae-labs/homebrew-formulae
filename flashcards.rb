class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.91/flashcards-darwin-arm64"
      sha256 "d43c213b2843249d4ec5e47d4de114c0269462163c3f9588995a5980f84899b9"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.91/flashcards-darwin-amd64"
      sha256 "4908e88d12b3fca07f084bbf6ff059108997da51095f8778f55e66af8a2103e3"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
