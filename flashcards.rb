class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.4'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.4/flashcards-darwin-arm64"
      sha256 '8a152ff0e5190a55fdfcbd834c988e15c4ead749585013c2a781a751068378b9'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.4/flashcards-darwin-amd64"
      sha256 'be72cd8ea6765de845957e07f8fc019705fe3b842015a15f57ff8f78719fdc12'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
