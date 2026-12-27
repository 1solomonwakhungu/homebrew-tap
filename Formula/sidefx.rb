class Sidefx < Formula
  include Language::Python::Virtualenv

  desc "Outbound effects journal, MCP proxy, and receipts for AI agents"
  homepage "https://github.com/1solomonwakhungu/sidefx"
  url "https://files.pythonhosted.org/packages/57/62/84af8b294a1bd07a24530b1dfddd4d06425f5c17f118c2feb4308e170ce5/sidefx-0.1.4.tar.gz"
  sha256 "226cf9132dcce25dcbc10fe33c19ecd9f2d1c75a99b3f7fe505ff7bcbcfd96d1"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sidefx --version")
    assert_match "mcp-proxy", shell_output("#{bin}/sidefx --help")

    config = testpath/".sidefx.json"
    system bin/"sidefx", "init", "--path", config
    assert_path_exists config
    output = shell_output("#{bin}/sidefx --db #{testpath}/sidefx.db status --json")
    assert_equal 0, JSON.parse(output)["total"]
  end
end
