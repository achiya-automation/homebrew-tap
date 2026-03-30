class SafariMcp < Formula
  desc "Safari browser automation for AI agents via Model Context Protocol"
  homepage "https://github.com/achiya-automation/safari-mcp"
  url "https://registry.npmjs.org/safari-mcp/-/safari-mcp-2.3.0.tgz"
  sha256 "73870e045204cffab96e8d99a617abe18e538226f423a82b9e6ebc699b5e1ab9"
  license "MIT"

  depends_on "node"
  depends_on :macos

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_predicate bin/"safari-mcp", :executable?
  end
end
