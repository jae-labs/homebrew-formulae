class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.83/flashcards-darwin-arm64"
      sha256 "7dfced6f4bede4a42ef1709dcf1c0e4d29289de000703dd0e5e462210414c27d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.83/flashcards-darwin-amd64"
      sha256 "0fa786d3203453685d4581d81a88ee6a061d8ad7e05433b72e25fad3e1a79301"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
