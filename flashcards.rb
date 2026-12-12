class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.67/flashcards-darwin-arm64"
      sha256 "a1a9f24c5f3abd4154a6d79a5076b32f02c21026fb9b9e76bf063bee422ee4bb"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.67/flashcards-darwin-amd64"
      sha256 "9d1048c8218704c284e2476d0340e27ce58de85c0da8e3440220f761b9da143c"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
