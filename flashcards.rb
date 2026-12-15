class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.105/flashcards-darwin-arm64"
      sha256 "e455e4b1de68bb817c3020d99fdf6b6119832e9bc3125e87ad1e48422e8a3192"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.105/flashcards-darwin-amd64"
      sha256 "b13ce73b65679e0d3adfbcd39e100d03068c48715c6b04bcde3854c6c1d7a1d1"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
