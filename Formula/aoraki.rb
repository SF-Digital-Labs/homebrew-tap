# typed: false
# frozen_string_literal: true

# Binary formula for the Aoraki CLI. Kept in sync with the latest GitHub
# release of SF-Digital-Labs/aoraki-cli by .github/workflows/sync.yml.
class Aoraki < Formula
  desc "Ship code to the Aoraki cloud from your terminal, by hand or by agent"
  homepage "https://sf-digital-labs.github.io/aoraki-cli/"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.7.0/aoraki-aarch64-apple-darwin.tar.gz"
      sha256 "42bc82b351ce2917ced572e9c64c2063d581eeeacddf67965aae40caf66874b0"
    else
      url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.7.0/aoraki-x86_64-apple-darwin.tar.gz"
      sha256 "fadc0864cbd206f10ad28d47e4cd0b8d5fcec42ffd05cfccef8e4b591e16f245"
    end
  end

  on_linux do
    url "https://github.com/SF-Digital-Labs/aoraki-cli/releases/download/v0.7.0/aoraki-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e6247c0ae5c009a475c4ccbc8904388166d474c7fd3e9401e48e322c48b4b372"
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
