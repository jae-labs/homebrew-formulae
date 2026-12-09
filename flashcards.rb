class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.40/flashcards-darwin-arm64"
      sha256 "69d27f5469ef3fd72d911bdb62e31784a966daa7d1af9f4886424b13fb067d8a"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.40/flashcards-darwin-amd64"
      sha256 "fb4f6bb471e32504a38e7275fcf0fd73ee29b09943c1086d2f57f29c82a2f9c9"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
