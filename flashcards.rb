class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.16/flashcards-darwin-arm64"
      sha256 "b6ca9b15a9359ad1bde3219b42435ae49e2c66cc284e3ce530ea9e531f404d1d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.16/flashcards-darwin-amd64"
      sha256 "9729cb42e8c57f3e8a2ef35bbd8a7a50fc45c7d89be611188df70e946a68fcaa"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
