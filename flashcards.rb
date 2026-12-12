class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.63/flashcards-darwin-arm64"
      sha256 "6c488252a4c4227d51f649425c442ad540c924441a455a47fe1b74c36a4b92b2"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.63/flashcards-darwin-amd64"
      sha256 "6669ecd3b673dd9f550b5850a110371a8c7851bf914675fbca85729a6aafaa99"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
