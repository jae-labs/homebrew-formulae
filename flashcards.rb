class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.34/flashcards-darwin-arm64"
      sha256 "ae71c5953d8d444390da6312d8c590ad028d5530221d11bb13be7f52c2e3a355"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.34/flashcards-darwin-amd64"
      sha256 "692f465239b5a0f1b4e1464ac5e788af1c6e341872142bec6353a96984f7e076"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
