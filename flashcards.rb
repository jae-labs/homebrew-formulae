class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.1'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.1/flashcards-darwin-arm64"
      sha256 'aa4b12eec2b6d797df8a2c2d0cbdbd2d9ff5fbaa693f3915c7451b5d5d5fe55f'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.1/flashcards-darwin-amd64"
      sha256 '7fc136e947f7cbfa6ed965b907dcdd8df3d1885390e044583e88b3049c1600f8'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
