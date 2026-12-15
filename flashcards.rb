class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.106/flashcards-darwin-arm64"
      sha256 "05bf56c4610d179ce001693dd18ea680a3f269c0b368027c89cc9882df395181"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.106/flashcards-darwin-amd64"
      sha256 "ef76f558d55d951e3eb08b8241384e0aac1be9e503900c164514786b949409d4"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
