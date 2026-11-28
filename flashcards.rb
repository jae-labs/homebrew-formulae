class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.20'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.20/flashcards-darwin-arm64"
      sha256 '42b1a91c6af7903778d3cd8e2ad32ff573ead956abeb7a02b98798949731cffa'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.20/flashcards-darwin-amd64"
      sha256 '7f2a03114e52f5fcc333b5d43a43d6bca65e6d924ccdb54c078591df50246c05'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
