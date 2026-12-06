class Mathaka < Formula
  desc "Fast single-binary local memory engine unifying T3 Code, Codex CLI, Antigravity, and Claude Code"
  homepage "https://github.com/fivetwentythree/mathaka"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-aarch64-apple-darwin.tar.gz"
      sha256 "01e5398d5dac054e513cee3ee665611343056b03bc8d679a0079ce4b9e6ffc0a"
    end
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-apple-darwin.tar.gz"
      sha256 "4fe0b8451bcf901ae182ebe378357cd1776b630575888b689504a1bb670036bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36f689a33dfc4fedb78d28c417488705393937bb1f92d3f6b3c64aaf05eba106"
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
