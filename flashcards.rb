class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.64/flashcards-darwin-arm64"
      sha256 "f47d67b9d6a9b3f9f315cbe0f0b61998d525962e0619cd93c9d010ad6e03c335"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.64/flashcards-darwin-amd64"
      sha256 "1378a0e0c7b20cd34ace86a2ff3bbda9d31475262b4969426db6e04c24ec2034"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
