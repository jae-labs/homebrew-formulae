class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.113/flashcards-darwin-arm64"
      sha256 "bb24a9692553c61fab1fe858d01391b312ed94253c7066ddb1cb023ce52885a7"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.113/flashcards-darwin-amd64"
      sha256 "70f1a113e706b574e29ee028de981937434fde4f6647f59f6e180e7b293e8bc3"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
