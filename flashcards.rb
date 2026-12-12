class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.76/flashcards-darwin-arm64"
      sha256 "a8b17bc5e82f1712caef530c165c31d4f8e99e0300f66a84d6a9fc0116de8455"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.76/flashcards-darwin-amd64"
      sha256 "7617bf2c4cc9675561825d417dd3ed9787687216326e82150596b9752e423a5e"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
