class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.58/flashcards-darwin-arm64"
      sha256 "13e13031229a749012db3db247d6a1dd18a5bba1b25956e877310ecc4c005213"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.58/flashcards-darwin-amd64"
      sha256 "bda69e771332d61166d521debcdbbabebe2a86ea05fd2af8aba085d1a1479449"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
