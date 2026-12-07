class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.30/flashcards-darwin-arm64"
      sha256 "84ff31887dbb5c31c8ea3bacc9a64a127ace0595b9439a87d840ad78e007ee32"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.30/flashcards-darwin-amd64"
      sha256 "d1e0927118c9ac89b34954f423802ecdd6e08d8da5cea6e9b7a790fd3fb7e389"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
