class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.48/flashcards-darwin-arm64"
      sha256 "a2b85aff9571ed40369b029cc67902d0bb42fde8b6d6fd042d021a810345451f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.48/flashcards-darwin-amd64"
      sha256 "7a22269b4348e98fce52d12480b7b614b8fc1569d8bdec60d9acf576c43f4757"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
