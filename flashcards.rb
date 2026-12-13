class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.96/flashcards-darwin-arm64"
      sha256 "98ec2a6f69957a508f416a3d96ee719372f8b567f396840bf13d67a69e88b622"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.96/flashcards-darwin-amd64"
      sha256 "11c06313978bb843460fa6f92626dca80bf29488c53891e8663498705c3823cb"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
