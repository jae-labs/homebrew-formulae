class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.39/flashcards-darwin-arm64"
      sha256 "40c2009ae9ac7d59d206c4a01e6eb3302428b93da4227b0d895a03e67f49c515"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.39/flashcards-darwin-amd64"
      sha256 "6a9ad7772d3d56f36570bf64ea724036f9ac8bd1108dee8da2616b5037a07154"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
