class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.9'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.9/flashcards-darwin-arm64"
      sha256 'b27a2c6f0de93f21c4bee6ed11d33396b9763d9c005928354e168bc34fc0dabf'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.9/flashcards-darwin-amd64"
      sha256 '12abc8b4a0303a4be1527f62346e4aa7e3587c4b41b160360d9261fb4ac6f53a'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
