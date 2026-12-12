class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.62/flashcards-darwin-arm64"
      sha256 "9b3bf118fb885ecad1191e6d7c787a300986dbceaee545ba8afe784aed42b932"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.62/flashcards-darwin-amd64"
      sha256 "f8b8ee921e3eecc37861a2994312f0485727dfed678da9f1129f9323d91bcd4a"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
