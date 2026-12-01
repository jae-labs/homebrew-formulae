class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.7'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.7/flashcards-darwin-arm64"
      sha256 '9580fc3cd5c0b7592475963c1180021b19115f449a34bb462355bbafb99e0cc2'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.7/flashcards-darwin-amd64"
      sha256 'be156a122bcbb144c0c37ce30de6fa5ebaaa138d8c8d4acdc082b1e446996a38'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
