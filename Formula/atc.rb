class Atc < Formula
  desc "Terminal board for supervising CLI coding agents"
  homepage "https://github.com/GiveMe-A-Name/atc"
  url "https://github.com/GiveMe-A-Name/atc/releases/download/v0.0.2/atc-0.0.2-darwin-arm64.tar.gz"
  version "0.0.2"
  sha256 "88306b8189f9338d4f6e74c114ee7a495d75fd716ce9d1107cafdb2e394e9ffd"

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
