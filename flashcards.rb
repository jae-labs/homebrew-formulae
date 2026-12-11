class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.57/flashcards-darwin-arm64"
      sha256 "9ec1853c7da81abdf03acc8e38a6142bf60555f830bf5057322e75ba5739e8ff"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.57/flashcards-darwin-amd64"
      sha256 "08d6f2d8697fc507c60eff268e1b4a7fdf71d77fd82756c54d632273e045ec90"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
