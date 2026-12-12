class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.84/flashcards-darwin-arm64"
      sha256 "78099b3f5a40d5b3e016a330bed410fcd778bc11e14c443b6f11d65006e10df0"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.84/flashcards-darwin-amd64"
      sha256 "3d29ffe26bcbde62206e2deff56e411c6e0268e4e2b25b8ba15132286eb1d031"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
