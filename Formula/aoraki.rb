# typed: false
# frozen_string_literal: true

# Binary formula for the Aoraki CLI. Kept in sync with the latest GitHub
# release of SF-Digital-Labs/aoraki-cli by .github/workflows/sync.yml.
class Aoraki < Formula
  desc "Ship code to the Aoraki cloud from your terminal, by hand or by agent"
  homepage "https://sf-digital-labs.github.io/aoraki-cli/"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.6.0/aoraki-aarch64-apple-darwin.tar.gz"
      sha256 "be1e0d3ed4a77619b999f40c2ec8d6dc7e775ed441400cd0b1872a973656533c"
    else
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.6.0/aoraki-x86_64-apple-darwin.tar.gz"
      sha256 "19871d9adfeaaded9e418923c7d0c340ab025a4b506069ff2b3dcfe94dc5a38a"
    end
  end

  on_linux do
    url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.6.0/aoraki-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ac2610ea74be501d7dd2b4cb825fd1bf9b71759e2974a7ebdd26c8c00e8b099d"
  end

  def install
    bin.install "aoraki"
  end

  test do
    assert_match "aoraki", shell_output("#{bin}/aoraki --version")
  end
end
