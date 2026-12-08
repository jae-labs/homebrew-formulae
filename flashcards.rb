class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.35/flashcards-darwin-arm64"
      sha256 "2de35343bc0a03a00c5c1b1757505c3bfecf67e9fe5a54323c6d24de9a6239b8"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.35/flashcards-darwin-amd64"
      sha256 "d3fda97214b02a5e7166b84527aa2d4587ad09aeff509c30e38869cc46632ce5"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
