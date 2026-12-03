class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.14/flashcards-darwin-arm64"
      sha256 "5927269d48b4927f4dd8935e29e9661f9aa820ef18ac3c85acb5fc01b38d080d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.14/flashcards-darwin-amd64"
      sha256 "55d2a14c67487e8a7f25fc1d0ef1ef0c87b2d64a8720d8ae1ea00ea667bf86de"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
