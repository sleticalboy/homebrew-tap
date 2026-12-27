class LazyMcpWrapper < Formula
  desc "Lightweight lazy stdio MCP proxy and shared daemon"
  homepage "https://github.com/sleticalboy/lazy-mcp-wrapper"
  version "0.5.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sleticalboy/lazy-mcp-wrapper/releases/download/v0.5.5/lazy-mcp-wrapper-darwin-arm64.tar.gz"
      sha256 "5c4395a5f09c02d33749e6909a1169e37838bc96b22630fd4d66bedabe341baa"
    else
      url "https://github.com/sleticalboy/lazy-mcp-wrapper/releases/download/v0.5.5/lazy-mcp-wrapper-darwin-amd64.tar.gz"
      sha256 "68c1165fbd34897e8dcac70e7fe173086410bfd3dfc2e86668fa8c65fe0ba5c6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sleticalboy/lazy-mcp-wrapper/releases/download/v0.5.5/lazy-mcp-wrapper-linux-amd64.tar.gz"
      sha256 "9039b6a66a9958f36840cc471b0f438d3cccefa727756c8141e61abe1a1c8cbf"
    end
  end

  def install
    bin.install Dir["lazy-mcp-wrapper-*"].first => "lazy-mcp-wrapper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazy-mcp-wrapper --version")
  end
end
