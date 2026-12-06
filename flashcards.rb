class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.21/flashcards-darwin-arm64"
      sha256 "f8078caf065637705f7722eccbb8dc5e61a8e3732f78f2fcd8a8a1b8b48b6f66"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.21/flashcards-darwin-amd64"
      sha256 "053dfe033b25f2a84bf78c815e34fbc682a858160c6b8fd3b5b13412999d931a"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
