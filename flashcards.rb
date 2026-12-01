class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.6'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.6/flashcards-darwin-arm64"
      sha256 '0828e87e3275b893bfcf0596970b6127cd90c0da379acc6a35c33807133f716a'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.6/flashcards-darwin-amd64"
      sha256 '929a912a400b9932e36d7e115264ecb2dbf916acb7f604c04d95b4a1aaa32ad0'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
