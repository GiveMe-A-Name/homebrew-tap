class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.3/atc-0.0.3-darwin-arm64.tar.gz"
  version "0.0.3"
  sha256 "188c438f4d30ab87552398f8e7b3e5cc2452e8374e646908d737697c2b6dfad7"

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
