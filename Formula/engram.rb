class Engram < Formula
  desc "Single-file local AI memory cartridges for Claude, ChatGPT, Gemini, and Cursor"
  homepage "https://dotengram.com"
  url "https://github.com/DotEngram/engram/archive/refs/tags/v1.0.0.tar.gz"
  license "MIT"
  head "https://github.com/DotEngram/engram.git", branch: "main"

  def install
    system "make", "engram"
    bin.install "engram"
  end

  test do
    assert_match "engram", shell_output("#{bin}/engram --version")
    assert_match "PASS", shell_output("#{bin}/engram security-selftest")
    assert_match "PASS", shell_output("#{bin}/engram ed25519-selftest")
  end
end
