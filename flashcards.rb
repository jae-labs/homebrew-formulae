class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.100/flashcards-darwin-arm64"
      sha256 "361abce5443b69ff769f5f4961a6e51a245b7bee48eaf1f4ba148911c923aab1"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.100/flashcards-darwin-amd64"
      sha256 "33943e75e806646011ecd9e7fa041f4940730b0ad24be72e02df0032c54ee327"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
