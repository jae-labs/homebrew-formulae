class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.73/flashcards-darwin-arm64"
      sha256 "67baa12a5d69c0d968e5cb3c80af84bbda9947e5cf22ed79aa58f8854cac5d86"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.73/flashcards-darwin-amd64"
      sha256 "44fbde7c6c55ee9518a8f52064753c9f5e861e5e682500818162485ddaa8bbfc"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
