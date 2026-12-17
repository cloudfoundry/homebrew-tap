#
# This code has been automatically generated. Any changes will be overwritten.
#
class CredhubCli < Formula
  desc "CredHub CLI"
  homepage "https://github.com/cloudfoundry/credhub-cli"
  version "2.9.65"

  if OS.mac?
    if Hardware::CPU.arm64?
      url "https://github.com/cloudfoundry/credhub-cli/releases/download/2.9.65/credhub-darwin-arm64-2.9.65.tgz"
      sha256 "b994fe025929f6ff75cc1cc218c1f1a295da298d0c08894457ac396764e56d25"
    else
      url "https://github.com/cloudfoundry/credhub-cli/releases/download/2.9.65/credhub-darwin-amd64-2.9.65.tgz"
      sha256 "e0f9c82891ecd50641f35b8656a57329941e360b41d0d88594efab02c320f507"
    end
  elsif OS.linux?
    if Hardware::CPU.arm64?
      url "https://github.com/cloudfoundry/credhub-cli/releases/download/2.9.65/credhub-linux-arm64-2.9.65.tgz"
      sha256 "f77b8ee0e6367c945b835c26ec1a07918b92ac106a267077d9801c4d45fed046"
    else
      url "https://github.com/cloudfoundry/credhub-cli/releases/download/2.9.65/credhub-linux-amd64-2.9.65.tgz"
      sha256 "fc248caa9e6f1dc6e621e90568bd8928480f0ab39550c395593a07f2a87b583c"
    end
  end

  def install
    bin.install "credhub"
  end

  test do
    system "#{bin}/credhub --help"
  end
end
