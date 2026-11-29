class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.3'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.3/flashcards-darwin-arm64"
      sha256 'f598e929bdf3c900434088e7cfa7bd44796467a3efce1ae1ca7f6b7cf9559f04'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.3/flashcards-darwin-amd64"
      sha256 '5a0693e5c741986c70d11c7527ee0230f16352badf2f77e97e90eb708b6e17c1'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
