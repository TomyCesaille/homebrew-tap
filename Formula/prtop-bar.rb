class PrtopBar < Formula
  desc "Menu bar view of your merge and pull requests, from review to production"
  homepage "https://github.com/TomyCesaille/prtop-bar"
  url "https://github.com/TomyCesaille/prtop-bar/archive/90388cc3053e2ba0493346da1492ceea77b290cf.tar.gz"
  version "0.1.0"
  sha256 "02d9c38cffd307fcf5ed1855e7fd401d662142fb03b8e75e3021fbfe384f7121"
  license "MIT"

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
