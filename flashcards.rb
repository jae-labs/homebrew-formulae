class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.94/flashcards-darwin-arm64"
      sha256 "a18736e4afd27e546b46439738ba8ee8279e2c54063205936627d2ef1de903dd"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.94/flashcards-darwin-amd64"
      sha256 "792ab5cc9487690d18a62fdc5e5bc2f9c320f62f34684c40b4816708b2c3469b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
