class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.29/flashcards-darwin-arm64"
      sha256 "cb4c9770b6b4e482d43e048755a0e5974a772821fc4041458820c8465275cf61"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.29/flashcards-darwin-amd64"
      sha256 "bef190ed6e42bfa447739f5318d28ef3e9cef53809a94744746b54b8c919174b"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
