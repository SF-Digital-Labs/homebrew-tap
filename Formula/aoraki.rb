# typed: false
# frozen_string_literal: true

# Binary formula for the Aoraki CLI. Kept in sync with the latest GitHub
# release of SF-Digital-Labs/aoraki-cli by .github/workflows/sync.yml.
class Aoraki < Formula
  desc "Ship code to the Aoraki cloud from your terminal, by hand or by agent"
  homepage "https://sf-digital-labs.github.io/aoraki-cli/"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.8.0/aoraki-aarch64-apple-darwin.tar.gz"
      sha256 "0738f5effeddcb2e679765300069d57452fe244a3ac193c21b83ede4dc94c1e7"
    else
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.8.0/aoraki-x86_64-apple-darwin.tar.gz"
      sha256 "eb79b8d19785641fb5c5100276ff20997ac60d86c120defdf1ed831568bde781"
    end
  end

  on_linux do
    url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.8.0/aoraki-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b7ece92f48cd54b2917f4ffb68bb2a260aa5928fae723f0bad1ade32c1d297ea"
  end

  def install
    bin.install "aoraki"
    # aok: the same program by its short name (aoraki-cli 0.7.0+;
    # older releases answer to it too, with aoraki in their hints)
    bin.install_symlink "aoraki" => "aok"
  end

  test do
    assert_match "aoraki", shell_output("#{bin}/aoraki --version")
    assert_match "aoraki", shell_output("#{bin}/aok --version")
  end
end
