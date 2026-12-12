class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.82/flashcards-darwin-arm64"
      sha256 "01eedc9983578207c5146dba8733d0077d90e9de4606b06697f946d49d451786"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.82/flashcards-darwin-amd64"
      sha256 "82b02a156078f376bd8d021bb2e4f055232106edad16ab3a52e4aa29769c5092"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
