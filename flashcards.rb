class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.85/flashcards-darwin-arm64"
      sha256 "13d26d4b1409a3bb87dda0f2db1c67c47e52a0efba3be16ecb5e2c74813f3ae3"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.85/flashcards-darwin-amd64"
      sha256 "fe991b7647a6ffd8512c8da8f05617b40fa93ef7e0148954318e0a18f9528e7e"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
