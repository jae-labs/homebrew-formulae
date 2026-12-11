class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.53/flashcards-darwin-arm64"
      sha256 "0f8b455f1514dafda026edc4b7b5cecf0f9179bc9e502d00ea241ea94692c2ed"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.53/flashcards-darwin-amd64"
      sha256 "0f742c881065b628106c3d23c5ef89e8a914b225001ac829ea03d395e4fca115"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
