class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.45/flashcards-darwin-arm64"
      sha256 "f15a2ff1e72ca843a31c7781b48b761ab44feafe3b21882f481f65f072a228ae"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.45/flashcards-darwin-amd64"
      sha256 "37e0df4c7aa926df6b88d448ce8541b64548838d35deed1584b1ab23a6c5b1ac"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
