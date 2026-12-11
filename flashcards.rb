class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.52/flashcards-darwin-arm64"
      sha256 "b22a30f24a7878eb8afedfd24cb57cfbb254015b2379efaf6c5467d627e1bb0b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.52/flashcards-darwin-amd64"
      sha256 "74394af3e7de0514d115f8f9900c1637b2e4fb6321b8673a17eedd08d61e481d"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
