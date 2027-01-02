# Official Homebrew Formula for DotEngram (`github.com/DotEngram/homebrew-tap`)
# Install: brew install DotEngram/tap/dotengram
class Dotengram < Formula
  desc "Drag-and-drop local memory cartridges shared across Claude Code, Codex, OpenCode, Gemini, and Cursor"
  homepage "https://dotengram.com"
  url "https://github.com/DotEngram/dotengram/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "5a32876b9348217e6c7eda8200a349bec58021e602826d7c2d9c1632f9aa1aa8"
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
