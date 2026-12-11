class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.55/flashcards-darwin-arm64"
      sha256 "127065f8dc4031baf06e2ad421ce07ee31e87910f847cd6f3f2924ed20befbe2"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.55/flashcards-darwin-amd64"
      sha256 "8e55c762292d63da288f6850e872e90eb4b314b02c4d6db3e856d7ea9df60c2e"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
