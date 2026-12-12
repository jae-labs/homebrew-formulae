class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.68/flashcards-darwin-arm64"
      sha256 "6bf5ce9da2613086cc31a5f5e1b981846bed4080d95701fb39ff71759cee021f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.68/flashcards-darwin-amd64"
      sha256 "078826520f911034bbde0e13a4eea343e6ba70ac5c9bd6238250e9db43be79e4"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
