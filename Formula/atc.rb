class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.7/atc-0.0.7-darwin-arm64.tar.gz"
  version "0.0.7"
  sha256 "6ffb8e7a7ac043ded17b6fc5e5b3f0ddf917725ab8ebafd4b8a6bf8c9460279f"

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
