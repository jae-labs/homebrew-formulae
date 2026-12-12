class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.60/flashcards-darwin-arm64"
      sha256 "4ce128b024781fd394ffd8bbfecb842c4e95a84dd06c4553da4206a3ac4e74de"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.60/flashcards-darwin-amd64"
      sha256 "ac2815609643462c5ad3cf2201b470318896796ccd1d40ce76b28d532320ae2f"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
