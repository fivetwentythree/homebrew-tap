class Mathaka < Formula
  desc "Fast single-binary local memory engine unifying T3 Code, Codex CLI, Antigravity, Claude Code, and Gemini Web"
  homepage "https://github.com/fivetwentythree/mathaka"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-aarch64-apple-darwin.tar.gz"
      sha256 "213792489495870749e4e6c6812794accae2c4536b9d73036da645a25589af19"
    end
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-apple-darwin.tar.gz"
      sha256 "2ff2f483b8690f2f9e79130f597bf34739705b68e1703b0db484d315cc6df247"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fivetwentythree/mathaka/releases/download/v#{version}/mathaka-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fc6ffd869f495aba3cd8b7751b0bdd9ab60dfd6315e00816884fe9b205eed38"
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
