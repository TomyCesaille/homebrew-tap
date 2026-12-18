class PrtopBar < Formula
  desc "Menu bar view of your merge and pull requests, from review to production"
  homepage "https://github.com/TomyCesaille/prtop-bar"
  url "https://github.com/TomyCesaille/prtop-bar/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e5596f847d0c7eed73b9f85a7f530879435cc0c6c2e6f43bc56d8cf84b98e531"
  license "MIT"

  bottle do
    root_url "https://github.com/TomyCesaille/homebrew-tap/releases/download/prtop-bar-0.1.0"
    sha256 arm64_tahoe: "c563ce8a43abcdedbfdef3e29725b3b087ea01cac526f63b49f74ecb2b8dd9b1"
  end

  depends_on macos: :sonoma
  depends_on "tomycesaille/tap/prtop"

  def install
    system "scripts/build-app.sh", "--disable-sandbox"
    prefix.install "dist/PrtopBar.app"
  end

  service do
    run opt_prefix/"PrtopBar.app/Contents/MacOS/PrtopBar"
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start PrtopBar now and at every login:
        brew services start prtop-bar
    EOS
  end

  test do
    assert_equal "PrtopBar #{version}",
                 shell_output("#{prefix}/PrtopBar.app/Contents/MacOS/PrtopBar --version").strip
  end
end
