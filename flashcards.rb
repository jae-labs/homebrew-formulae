class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.65/flashcards-darwin-arm64"
      sha256 "21e9c21135b74af8f3575a3f0719a4d5cc8afa4b6f5e043ce1f28d61d7ea2ffc"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.65/flashcards-darwin-amd64"
      sha256 "291170d81c8c669b4349609e40139da730aa283d13d7283b81ccd96574fa0746"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
