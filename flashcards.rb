class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.10'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.10/flashcards-darwin-arm64"
      sha256 '71433aea6421b4e8dafbc248ae6ba5bd172837d60b1807a5018a8f1d877e26ac'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.10/flashcards-darwin-amd64"
      sha256 '4e45cf3294c6e51d28a4cdf784be6e6285ba140d35c7666977b97fe91774689a'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
