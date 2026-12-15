class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.110/flashcards-darwin-arm64"
      sha256 "eb459915f03e185e9585b6b16720ec460df56a10cadf7fc6e5f1e915397a519d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.110/flashcards-darwin-amd64"
      sha256 "69969e83731dec18de8a57b1f7c22db367661a96b25c7432282d2b6a72c21f0e"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
