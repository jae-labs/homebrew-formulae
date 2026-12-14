class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.99/flashcards-darwin-arm64"
      sha256 "64977823645ae60344da29388083a0e9e6504d1d40c98ea2dc8523a7ce62ed82"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.99/flashcards-darwin-amd64"
      sha256 "50352f0ae68ffa32464b8926f0338271f5abcef8b2c4ccdec1faeb6bdf016d29"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
