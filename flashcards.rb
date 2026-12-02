class Flashcards < Formula
  desc 'Flashcards - AI-powered flashcards CLI'
  homepage 'https://github.com/jae-labs/flashcards'
  version 'v0.0.8'
  license 'MIT'

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.8/flashcards-darwin-arm64"
      sha256 '8ef0b55a39d1a0edf9fc6a5f36a286ccd6a05d5a6001d28426c8b99627024ede'
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.8/flashcards-darwin-amd64"
      sha256 '5cc6f56b7fbf71f68eda9a4ac75c2d739be7c16951ed72233b0dcf7499fb64f0'
    end
  end

  def install
    bin.install Dir['flashcards-*'].first => 'flashcards'
  end

  test do
    system "#{bin}/flashcards", '--version'
  end
end
