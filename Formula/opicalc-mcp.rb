class OpicalcMcp < Formula
  desc "MCP server for the OpiCalc clinical reference API"
  homepage "https://github.com/jjingofarouk/opicalc-mcp"
  url "https://github.com/jjingofarouk/opicalc-mcp/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "d0f0e696e0756c4035c846e5d223029e4df0a3b0bfffd3f652be94ec2d58b90a"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "src", "package.json"
    inreplace libexec/"bin/opicalc-mcp.mjs", "#!/usr/bin/env node", "#!#{formula_opt_bin("node")}/node"
    chmod 0755, libexec/"bin/opicalc-mcp.mjs"
    bin.install_symlink libexec/"bin/opicalc-mcp.mjs" => "opicalc-mcp"
  end

  test do
    request = '{"jsonrpc":"2.0","id":1,"method":"initialize"}' + "\n"
    output = pipe_output(bin/"opicalc-mcp", request, 0)
    assert_match '"name":"opicalc-mcp"', output
    assert_match '"version":"1.0.1"', output
  end
end
