class Psync < Formula
  desc "A utility to sync source code with a remote machine"
  homepage "https://github.com/plesk/psync"
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://github.com/plesk/psync/releases/download/v1.1.0/psync_1.1.0_darwin_arm64.tar.gz"
      sha256 "d7d542f9681edc4b1bf1fd22bb73321afeb8887ff9ddb6c416ab0266eac1ed7f"
    end
    on_intel do
      url "https://github.com/plesk/psync/releases/download/v1.1.0/psync_1.1.0_darwin_amd64.tar.gz"
      sha256 "33276bd6290e68d32cf47963c1123f331a09fb410f76d5c7a51dfe78c1358ddf"
    end
  end

  def install
    bin.install "psync"
  end

  test do
    system "#{bin}/psync", "--version"
  end
end
