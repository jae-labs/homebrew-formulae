class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.2'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.2/flashcards-darwin-arm64"
      sha256 '3d9317b955c84c5211c878822d454455edc78c45abc2e9eb292eb6465e2638f6'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.2/flashcards-darwin-amd64"
      sha256 'dca354041305bbb0ce69c495a33cd06c6ffe627556247e04f2e565ad9534f173'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
