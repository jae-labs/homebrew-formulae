class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.69/flashcards-darwin-arm64"
      sha256 "92ed0f1b5f1acac4e860708eea0a14771d96049fafde35557e755709292a6e7b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.69/flashcards-darwin-amd64"
      sha256 "e69b9c8eddf778314dd327e4593499853000a7f8c6966b4ea7d443ec94515bba"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
