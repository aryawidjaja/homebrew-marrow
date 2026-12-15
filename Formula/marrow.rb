class Marrow < Formula
  desc "Persistent, shared memory for AI agents - so they stop forgetting and stop colliding"
  homepage "https://github.com/aryawidjaja/marrow"
  url "https://github.com/aryawidjaja/marrow/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "78dfcdb63437f40bdc5f96ef73fceaf165f5e6e411b1b93c5fe545fa2f94071f"
  license "AGPL-3.0-only"
  head "https://github.com/aryawidjaja/marrow.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "crates/marrow-cli"
    system "cargo", "install", "--locked", "--root", prefix, "--path", "crates/marrow-mcp"
    system "cargo", "install", "--locked", "--root", prefix, "--path", "crates/marrow-web"
    # marrowd delivers agent messages; marrow-mcp starts it from the same bin directory
    system "cargo", "install", "--locked", "--root", prefix, "--path", "crates/marrow-daemon"
  end

  def caveats
    <<~EOS
      Next steps:
        cd your-project
        marrow setup            # wire this project into Claude Code (add --global for every project)
        # then restart Claude Code

      Onboard an existing repo with `marrow ingest`, and capture a session anytime with /marrow-save.

      Search is keyword by default. For smarter meaning-based recall, enable semantic search (opt-in):
        cargo install --git https://github.com/aryawidjaja/marrow marrow-cli marrow-mcp --features embed-fastembed
        marrow embed fastembed

      Docs: https://github.com/aryawidjaja/marrow
    EOS
  end

  test do
    assert_match "marrow 1.1.1", shell_output("#{bin}/marrow --version")
  end
end
