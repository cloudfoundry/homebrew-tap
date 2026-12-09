#
# This code has been generated automatically. Any changes will be overwritten.
#
class Bbr < Formula
  desc "BOSH Backup and Restore CLI"
  homepage "https://github.com/cloudfoundry/bosh-backup-and-restore"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cloudfoundry/bosh-backup-and-restore/releases/download/v1.9.84/bbr-1.9.84-darwin-arm64"
      sha256 "75f889bc78dd009ed8cf915d6a73012c657bc34a8413502c9c06ca4018015645"
    else
      url "https://github.com/cloudfoundry/bosh-backup-and-restore/releases/download/v1.9.84/bbr-1.9.84-darwin-amd64"
      sha256 "40c951ddeadd01b6baee4f99c7b8b6d1098ef485ca66d985fba609ddad153b39"
    end
  elsif OS.linux?
    url "https://github.com/cloudfoundry/bosh-backup-and-restore/releases/download/v1.9.84/bbr-1.9.84-linux-amd64"
    sha256 "796a769d49770d53277732c89f96cb4e31cd2c02881db64f024dc46285145000"
  end

  def install
    binary_name = "bbr"

    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "bbr-1.9.84-darwin-arm64" => binary_name
      else
        bin.install "bbr-1.9.84-darwin-amd64" => binary_name
      end
    elsif OS.linux?
      bin.install "bbr-1.9.84-linux-amd64" => binary_name
    end
  end

  test do
    system "#{bin}/bbr", "version"
  end
end
