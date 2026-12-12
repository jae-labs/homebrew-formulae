class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.66/flashcards-darwin-arm64"
      sha256 "e2afdceca66c724bb5eacba837ed160e08b318e03d9b7a67d60474c4c1ab961a"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.66/flashcards-darwin-amd64"
      sha256 "d9a16715462c984975ba18da83d4e78d5dcd48694b07143b2c05dff42289356f"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
