class SafariMcp < Formula
  desc "Safari browser automation for AI agents via Model Context Protocol"
  homepage "https://github.com/achiya-automation/safari-mcp"
  url "https://registry.npmjs.org/safari-mcp/-/safari-mcp-2.2.0.tgz"
  sha256 "f5f6c6513c4f8de6fe257e01dd5f35c155889d99e075b22a409595116fe0003f"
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
