class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.97/flashcards-darwin-arm64"
      sha256 "c9e5c59b79690afd582ec13ea9ba2184ae33f4188daf3c7e2870b61a07994b75"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.97/flashcards-darwin-amd64"
      sha256 "f499430b80d9dd11e94e3bd55eb81548828082be2336f383403d9a1ade461f53"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
