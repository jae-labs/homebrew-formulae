class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.87/flashcards-darwin-arm64"
      sha256 "5bad1b8760c4e514971d432a61f33e6397f83540062346b7553383d2aae893d0"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.87/flashcards-darwin-amd64"
      sha256 "d24ac7c6bdd694a5d7f20f0ee564ad4e00c04b35349ad3e48bea36e4e67c0eb4"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
