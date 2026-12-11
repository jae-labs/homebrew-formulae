class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.56/flashcards-darwin-arm64"
      sha256 "fd41a8e4aadadfd672a7d512c94e0c359694a683c73020d339a6f8a2513ffdcc"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.56/flashcards-darwin-amd64"
      sha256 "460f5dfe1f65f280dbe2213ac0bfdd16824e73211607d74a44edca1b1669123f"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
