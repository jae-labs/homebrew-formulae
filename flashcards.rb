class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.25/flashcards-darwin-arm64"
      sha256 "f425719c74d0cf6088022cfaa077955b6407c222d4469ef0a40f2c499178b81e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.25/flashcards-darwin-amd64"
      sha256 "38e85b768ec629364e42cc24b0f11f6268da529e302b00028e6d0b64183b5a00"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
