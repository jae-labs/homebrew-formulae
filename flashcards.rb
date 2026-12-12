class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.86/flashcards-darwin-arm64"
      sha256 "ac8d21261ae9c3fa9e6b07091b994960777e7cad4c3b449075c067bc43c55d4c"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.86/flashcards-darwin-amd64"
      sha256 "7d03f80cab9baef38d28cbe6031b4449677fc1a0371523e3523b19ee957eb80e"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
