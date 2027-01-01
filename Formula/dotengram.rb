# Official Homebrew Formula for DotEngram (`github.com/DotEngram/homebrew-tap`)
# Install: brew install DotEngram/tap/dotengram
class Dotengram < Formula
  desc "Drag-and-drop local memory cartridges shared across Claude Code, Codex, OpenCode, Gemini, and Cursor"
  homepage "https://dotengram.com"
  url "https://github.com/DotEngram/dotengram/archive/refs/tags/v1.0.0.tar.gz"
  # Post-tag placeholder: replace with the actual SHA-256 of v1.0.0.tar.gz after pushing tag v1.0.0.
  sha256 "REPLACE_WITH_RELEASE_TARBALL_SHA256"
  license "Apache-2.0"
  head "https://github.com/DotEngram/dotengram.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "dotengram", shell_output("#{bin}/dotengram --version")
    assert_match '"all_pass":true', shell_output("#{bin}/dotengram security-selftest")
    assert_match '"all_pass":true', shell_output("#{bin}/dotengram ed25519-selftest")
    assert_match '"sha256_nist":true', shell_output("#{bin}/dotengram audit-selftest")
    assert_match '"dry_run":true', shell_output("#{bin}/dotengram setup --dir #{testpath} --dry-run --json")
  end
end
