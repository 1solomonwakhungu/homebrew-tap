class HandoffVerify < Formula
  include Language::Python::Virtualenv

  desc "Deterministic, zero-LLM claim and scope verifier for AI coding agents"
  homepage "https://github.com/1solomonwakhungu/handoff-verify"
  url "https://files.pythonhosted.org/packages/ac/9f/d89d48d8ff2bc0ecc2f1ab68cce4c95b7c3ef4ab9c46efcd7457fde07d7b/handoff_verify-0.2.0.tar.gz"
  sha256 "569156950e27dfc836e5fdca3c58ba9f6eb972f9430ac2940cd7ec2b2b7d2fdf"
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
