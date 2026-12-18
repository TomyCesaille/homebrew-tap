class Prtop < Formula
  include Language::Python::Virtualenv

  desc "Live terminal table of your merge and pull requests, from review to production"
  homepage "https://github.com/TomyCesaille/prtop"
  url "https://github.com/TomyCesaille/prtop/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "c7a0af58fa334a9cfbff6ec6729c938e293a18c78584fe633ce8935609d68182"
  license "MIT"

  bottle do
    root_url "https://github.com/TomyCesaille/homebrew-tap/releases/download/prtop-0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6e641bbe1dc683cf3b92cbed371ee5e0e0a445cb8ce5c04e53a97dab611d77e3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a6a9e4354e592dbd1eead2403fb120a450d6d1786563e6e3a5c13f77c752097d"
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
