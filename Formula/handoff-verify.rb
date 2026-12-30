class HandoffVerify < Formula
  include Language::Python::Virtualenv

  desc "Deterministic, zero-LLM claim and scope verifier for AI coding agents"
  homepage "https://github.com/1solomonwakhungu/handoff-verify"
  url "https://files.pythonhosted.org/packages/1a/ac/1f7344359d40e6f53dccaae8fdd29a3b1bdab233b219459909ed11a358c6/handoff_verify-0.4.1.tar.gz"
  sha256 "369e5a66bfa6ac1dcfcbc3ac3b765929ab38bd35d8d1f2e6fd74cc78e0afb0d0"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/handoff-verify --version")
    assert_match "check", shell_output("#{bin}/handoff-verify --help")

    transcript = testpath/"transcript.jsonl"
    transcript.write <<~JSON
      {"type":"assistant","message":{"role":"assistant","content":[{"type":"text","text":"All done."}]}}
    JSON
    output = shell_output("#{bin}/handoff-verify check #{transcript} --format json")
    assert_equal true, JSON.parse(output)["passed"]
  end
end
