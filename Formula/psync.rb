class Psync < Formula
  desc "A utility to sync source code with a remote machine"
  homepage "https://github.com/plesk/psync"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/plesk/psync/releases/download/v1.2.0/psync_1.2.0_darwin_arm64.tar.gz"
      sha256 "7db682042260ea248521f735e0cdaa854964a6ff1d23e3c99db5810bb4ab1021"
    end
    on_intel do
      url "https://github.com/plesk/psync/releases/download/v1.2.0/psync_1.2.0_darwin_amd64.tar.gz"
      sha256 "a296abf8b74958635f91c7d152730b9c2f6817ec51163b468a27d900479e1853"
    end
  end

  def install
    bin.install "psync"
  end

  test do
    system "#{bin}/psync", "--version"
  end
end
