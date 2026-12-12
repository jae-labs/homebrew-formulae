class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.89/flashcards-darwin-arm64"
      sha256 "d7800a3a4a88180c625959a0fa94a4025e28d8e83e0245aa4c46cb24964dd90d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.89/flashcards-darwin-amd64"
      sha256 "077ae804b437816acfd5183d60a3b0ec59538f6d58b3c829ba8dc2befcfbe581"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
