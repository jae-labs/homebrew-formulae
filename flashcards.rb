class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.78/flashcards-darwin-arm64"
      sha256 "337a0f89c7711d49b0f8a213ca3b59a8cf07cd093e90a55f18cc93f172dfca53"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.78/flashcards-darwin-amd64"
      sha256 "bc251fc6251cd1ffc3e276e0e1471ccc662510ffc1e70746a0a46de503e1efc4"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
