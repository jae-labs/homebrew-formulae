class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.112/flashcards-darwin-arm64"
      sha256 "750bcca67e6cd7b9745fb8c0912f17e4f80155b67c8c9cab005ef723b7145798"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.112/flashcards-darwin-amd64"
      sha256 "914a39acf77fe864194d0180ecd0b6f99bec3633d2a7e9c62d3df98cd029bac3"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
