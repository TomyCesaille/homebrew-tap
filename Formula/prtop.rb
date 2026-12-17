class Prtop < Formula
  include Language::Python::Virtualenv

  desc "Live terminal table of your merge and pull requests, from review to production"
  homepage "https://github.com/TomyCesaille/prtop"
  url "https://github.com/TomyCesaille/prtop/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "1644c16f054a1c6e40be684eb6965a3a1daa5eb6e92438e4e46ffecd28f2dd4e"
  license "MIT"

  bottle do
    root_url "https://github.com/TomyCesaille/homebrew-tap/releases/download/prtop-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "82b2a904478d6914aa4f056718f58831d884c5b55750ccf07ba1725965dfb8fe"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ae6a6d8aa40bccb045e16bb56dc0217a1c982078606838a65e0419e3e0b8728e"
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
