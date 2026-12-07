class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.27/flashcards-darwin-arm64"
      sha256 "57e7dace42f4c7834fb427b7022af4ad1c212594527364628fff090dde3da014"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.27/flashcards-darwin-amd64"
      sha256 "8d9a7af06b33c28d65c6aed53f471bb8ebd114e1655af4ef858ef2b57ddad52f"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
