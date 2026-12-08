class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.37/flashcards-darwin-arm64"
      sha256 "99058bd522e47f7b4cb7387534c671812a15af04e2735ebcf81ac474c657171b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.37/flashcards-darwin-amd64"
      sha256 "da3b23d69c3c65cfce69adb8dbbd37efed38b617e38f3bf884af1b0790430656"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
