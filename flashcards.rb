class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.23/flashcards-darwin-arm64"
      sha256 "20bc705d39634d3e19caceb94c886301de9fa672d39d23c973bd7f12fa643444"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.23/flashcards-darwin-amd64"
      sha256 "b6a5ab9ac41527807546abb0daf43ee54f05b00b3fe800ec8a33ed0bbaf93b96"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
