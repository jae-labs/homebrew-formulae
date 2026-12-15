class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.102/flashcards-darwin-arm64"
      sha256 "db07d03dff0b235f29780403f54f7784db89e5e529df3ab1f9dbabd72b557a4f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.102/flashcards-darwin-amd64"
      sha256 "b5016265b0620000bb7c4f31a6396e7d749e1ee00ce0e7b65cb1c7ccc8d21a0c"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
