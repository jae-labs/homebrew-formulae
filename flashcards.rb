class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.107/flashcards-darwin-arm64"
      sha256 "336c60a0482b51ed7776b79b4c38022f52deeb5eb720c33cae911282b4b4581b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.107/flashcards-darwin-amd64"
      sha256 "753c985f9d945af50bf0eb04d0bdcf2479a0178f4684bf3153d35d379193c238"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
