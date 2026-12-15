class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.109/flashcards-darwin-arm64"
      sha256 "d476dd0ac0f28d43b9e334919283391f93174b04b363493194117c6815099c3f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.109/flashcards-darwin-amd64"
      sha256 "a4d35796fa6bc306e697359a5de6a0ea30cad8e625aed3568aa9e1678a87229c"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
