class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.8/atc-0.0.8-darwin-arm64.tar.gz"
  version "0.0.8"
  sha256 "ac049d0108d062919c4dd901098dd05cef05dc2305a17904c2df1db936eed789"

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
