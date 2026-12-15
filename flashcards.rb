class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.111/flashcards-darwin-arm64"
      sha256 "fc4afeebcabdc1379d6debd5f46754c06cf5b22f9c43ead4f3cce8124acc5270"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.111/flashcards-darwin-amd64"
      sha256 "b2941c79c1998af1856340022ad1604d0e92b8a28325a387b758f6eab7e1255b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
