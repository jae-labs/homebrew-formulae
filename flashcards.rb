class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.17/flashcards-darwin-arm64"
      sha256 "8d42f8a50d55f4878f0980fed26eb737a16920107cf16745606da338bf6b6116"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.17/flashcards-darwin-amd64"
      sha256 "7dfebb6a1980c9a917f88fb2e70b4ca6badd30423d521a4fb8d2a3ffe351c6da"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
