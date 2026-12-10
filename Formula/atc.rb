class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.6/atc-0.0.6-darwin-arm64.tar.gz"
  version "0.0.6"
  sha256 "d0591bbaf4c9f0d785b8cf69f83eba7fa627b7ae040abc64cedda370b3e718a5"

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
