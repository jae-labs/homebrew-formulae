class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.111/flashcards-darwin-arm64"
      sha256 "97a00e57a8782265a1fc9488c4d21519484b98429ffdf683ef1919e2e5fbe530"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.111/flashcards-darwin-amd64"
      sha256 "92ac8fc1252664bfa9edfa825a806a3fbe2de19a3643cad7286c9fc7057170b1"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
