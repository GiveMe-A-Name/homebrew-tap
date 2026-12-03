class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.1/atc-0.0.1-darwin-arm64.tar.gz"
  version "0.0.1"
  sha256 "e270cdef559e18c41fe825382c002a74e064bf1282b1ebbd1cba1c6fd41edc4b"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "neurosnap/tap/zmx"

  def install
    bin.install "atc"
  end

  test do
    assert_match "Status Indicators", shell_output("#{bin}/atc --help")
  end
end
