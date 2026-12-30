class Sidefx < Formula
  include Language::Python::Virtualenv

  desc "Outbound effects journal, MCP proxy, and receipts for AI agents"
  homepage "https://github.com/1solomonwakhungu/sidefx"
  url "https://files.pythonhosted.org/packages/bd/d1/b088f8107403cf494f74eafbf00bf2609967fea57390c51d3fdc1161afb9/sidefx-0.1.6.tar.gz"
  sha256 "01ee8916e23a838adcfccd338d3ef958004fff7d7815264413e074f1f261fba0"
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
