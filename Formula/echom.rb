class Echom < Formula
  desc "Expose a local port through an echom server"
  homepage "https://github.com/infolab-dev/echom"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/infolab-dev/echom/releases/download/v#{version}/echom-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "692319f2538b0b6eeccf4556d66ba92fd02fb1c4583cbbd6d8f70931231a431a"
    end
    on_intel do
      url "https://github.com/infolab-dev/echom/releases/download/v#{version}/echom-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "56dcf36adce0a89c6842e8051e766b3bba5212933c658823dcd7fc299d06981a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/infolab-dev/echom/releases/download/v#{version}/echom-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ed498221155b8bd02888c6958abb3c715a7913f92c79a06fb400a78b08be4a7"
    end
    on_intel do
      url "https://github.com/infolab-dev/echom/releases/download/v#{version}/echom-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc2dd828850beac609a7cd7f8ccc7e74f405069c03b74aad649ec1afd8bc4e92"
    end
  end

  def install
    bin.install "echom"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/echom --version")
  end
end
