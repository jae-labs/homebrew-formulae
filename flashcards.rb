class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.26/flashcards-darwin-arm64"
      sha256 "3342e2817f7dda95d7938d9cd522583b6b87c1ae3a6104c1bf34671e1b07348d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.26/flashcards-darwin-amd64"
      sha256 "1ba13067006e4c964038ab901ca72928c4bd4e9352cb462fdf9098d9d7abfe20"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
