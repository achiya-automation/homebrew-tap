class SafariMcp < Formula
  desc "Safari browser automation for AI agents via Model Context Protocol"
  homepage "https://github.com/achiya-automation/safari-mcp"
  url "https://registry.npmjs.org/safari-mcp/-/safari-mcp-2.24.2.tgz"
  sha256 "16594a464896398aa49a591cb2594cacdd5b80c05142faad66285cad3e36a18f"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_predicate bin/"safari-mcp", :executable?
  end
end
