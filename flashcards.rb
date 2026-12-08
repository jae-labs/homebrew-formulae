class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.32/flashcards-darwin-arm64"
      sha256 "7927e7d99cf8c633cbc73a291b069d9eac39fef6ee04713d35675593f34051ec"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.32/flashcards-darwin-amd64"
      sha256 "a3cdf69ff74652e0749c16ac88e914e6d482865af9b6330b7600afccf271e14d"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
