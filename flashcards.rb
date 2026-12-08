class Flashcards < Formula
  desc "AI-powered CLI for studying with flashcards"
  homepage "https://github.com/jae-labs/flashcards"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.36/flashcards-darwin-arm64"
      sha256 "2b54d80da6ae1fd10015773f06d1c4175af2bbf0bc3f95843a40e2779650dc06"
    elsif Hardware::CPU.intel?
      url "https://github.com/jae-labs/flashcards/releases/download/v0.0.36/flashcards-darwin-amd64"
      sha256 "0ec05b3b42c36d42fc4032039c59e2b099c75f02f8616b5d71d57af88aff8c41"
    end
  end

  def install
    bin.install Dir["flashcards-*"].first => "flashcards"
  end

  test do
    system "#{bin}/flashcards", "--version"
  end
end
