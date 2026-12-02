class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.11'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.11/flashcards-darwin-arm64"
      sha256 '1dbc20a4a62f2733014ec79c63ca34a5332f3b9708d698cb20b7792742bed9b3'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.11/flashcards-darwin-amd64"
      sha256 '824739c020e9f868475fef08f81c54b95ab975e87a2b7803591b068d00437110'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
