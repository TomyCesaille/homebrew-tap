class Prtop < Formula
  include Language::Python::Virtualenv

  desc "Live terminal table of your merge and pull requests, from review to production"
  homepage "https://github.com/TomyCesaille/prtop"
  url "https://github.com/TomyCesaille/prtop/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "5a0bb95a50bfa8837324706643c461a14e97720373176c55371b24daa6a615fd"
  license "MIT"

  bottle do
    root_url "https://github.com/TomyCesaille/homebrew-tap/releases/download/prtop-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "56b6a3664e3a3c995404e0d78e8d9f529f2a3fce94d5ffe6fe963417d54b7dc9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "10e233ac5d5ced347c659129be465d7a0a8996b37eb9ed45c7d0141f3530f40a"
  end

  depends_on "gh"
  depends_on "glab"
  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "prtop #{version}", shell_output("#{bin}/prtop --version")
    assert_match "awaiting prod trigger", shell_output("#{bin}/prtop --demo")
  end
end
