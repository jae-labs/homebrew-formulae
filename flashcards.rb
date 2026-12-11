class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.47/flashcards-darwin-arm64"
      sha256 "f825a83859b6000f27ea542b04fb1717a5bf5b0532260ab019d01fe92df57907"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.47/flashcards-darwin-amd64"
      sha256 "29785bef51b151a93d71e8b37563573ef6462e347786cda1f7b46cb56fc0f9ae"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
