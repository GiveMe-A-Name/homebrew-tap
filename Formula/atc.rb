class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.5/atc-0.0.5-darwin-arm64.tar.gz"
  version "0.0.5"
  sha256 "5a5c283a6bf84b33cbdf448b480524bf759080c68a77cd6d4add4ab736b679f9"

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
