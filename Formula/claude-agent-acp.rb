class ClaudeAgentAcp < Formula
  desc "ACP adapter for the Claude Agent SDK"
  homepage "https://github.com/agentclientprotocol/claude-agent-acp"
  url "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/v0.120.1/claude-agent-acp-darwin-arm64.zip"
  sha256 "5321eed994dba4b8cdf382fd7f81440de799751b8db9a5229a03e4850a299aa8"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Both files must stay in one directory; only the adapter goes on PATH,
    # so the bundled `claude` does not clash with your own Claude Code.
    libexec.install "claude-agent-acp", "claude"
    bin.install_symlink libexec/"claude-agent-acp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-agent-acp --version")
  end
end
