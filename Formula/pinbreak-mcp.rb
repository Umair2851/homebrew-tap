class PinbreakMcp < Formula
  desc "Check mobile certificate pins offline with a local MCP server"
  homepage "https://pinbreak.dev/agents"
  url "https://github.com/Umair2851/pinbreak-mcp/releases/download/v1.0.0/pinbreak-mcp-1.0.0.tgz"
  sha256 "98712098e76880dfcdb64921ee385edc1d03b603c2461045dbef56acd9d864cb"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "server.cjs", "engine.cjs", "release-check.txt", "data", "skills", "test.cjs"
    (bin/"pinbreak-mcp").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/server.cjs" "$@"
    SH
  end

  test do
    request = { jsonrpc: "2.0", id: 1, method: "tools/list" }
    result = JSON.parse(pipe_output(bin/"pinbreak-mcp", request.to_json + "\n", 0))
    assert_equal 3, result.fetch("result").fetch("tools").length
    system Formula["node"].opt_bin/"node", libexec/"test.cjs"
  end
end
