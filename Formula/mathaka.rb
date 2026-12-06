class Mathaka < Formula
  desc "Fast single-binary local memory engine unifying T3 Code, Codex CLI, Antigravity, Claude Code, and Gemini Web"
  homepage "https://github.com/fivetwentythree/mathaka"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-aarch64-apple-darwin.tar.gz"
      sha256 "1478bd2a054f2162c980a547af341e6d4265436a6bc1252f2e08ce45ce094fb7"
    end
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-apple-darwin.tar.gz"
      sha256 "9bd2174143e35eb79dd732ef149216077d557ab61a0926bb7b592a9b53453b4c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaed13d3b3ad51bc0adebbc79d3aec1d4a9c3c1ea396331a80f995fe6b2f9a1f"
    end
  end

  def install
    bin.install "mathaka"
  end

  def caveats
    <<~EOS
      Run `mathaka setup` to index your local history, register the MCP server,
      and start background sync.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mathaka --version")
  end
end
