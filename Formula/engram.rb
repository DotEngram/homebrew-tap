# Official Homebrew Formula for DotEngram (`github.com/DotEngram/homebrew-tap`)
# Install: brew install DotEngram/tap/engram
class Engram < Formula
  desc "Drag-and-drop local memory cartridges shared across Claude, ChatGPT, Gemini, OpenCode, and Cursor"
  homepage "https://dotengram.com"
  url "https://github.com/DotEngram/engram/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "REPLACE_WITH_RELEASE_TARBALL_SHA256"
  license "MIT"
  head "https://github.com/DotEngram/engram.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "engram", shell_output("#{bin}/engram --version")
    assert_match '"all_pass":true', shell_output("#{bin}/engram security-selftest")
    assert_match '"all_pass":true', shell_output("#{bin}/engram ed25519-selftest")
    assert_match '"sha256_nist":true', shell_output("#{bin}/engram audit-selftest")
    assert_match '"dry_run":true', shell_output("#{bin}/engram setup --dir #{testpath} --dry-run --json")
  end
end
