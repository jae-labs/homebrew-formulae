class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.5'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.5/flashcards-darwin-arm64"
      sha256 '7b672e8fe10489bf1e73346b1bd450b6bc6a5f76d17fe969bfdf2b7e3b0e0ed8'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.5/flashcards-darwin-amd64"
      sha256 'f1d24734463469c37a2491f587dba2e40ce3f17c34d553730092b48c43157e0d'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
