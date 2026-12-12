class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.79/flashcards-darwin-arm64"
      sha256 "bbb1c621e05a03a28ec04730d51a9ebf493fcb1b978119ad38156163791d1b8f"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.79/flashcards-darwin-amd64"
      sha256 "2110df755ed2e9a8d4c6bd8708eca03dfb8f529957b71fde2b9c623926c6f3ab"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
