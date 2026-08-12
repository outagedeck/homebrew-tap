# frozen_string_literal: true

# Installs the prebuilt OutageDeck CLI release for the current platform.
class Outagedeck < Formula
  desc "Check live cloud and SaaS status from your terminal or CI"
  homepage "https://outagedeck.com"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outagedeck/cli/releases/download/v0.1.3/outagedeck_0.1.3_darwin_arm64.tar.gz"
      sha256 "d5538457325cdae51b39d993f5a87e51a7a30be04656be1dbf65d348c4c04f1b"
    else
      url "https://github.com/outagedeck/cli/releases/download/v0.1.3/outagedeck_0.1.3_darwin_amd64.tar.gz"
      sha256 "3d3926244230b7a3526affe8d2844d8849f89f05c9f57d06abfe8d02ba71552b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outagedeck/cli/releases/download/v0.1.3/outagedeck_0.1.3_linux_arm64.tar.gz"
      sha256 "ad14c9a7902732d7236cb51a1545cc54f53a2cfeb2bd2bdc6d987f075bd25c79"
    else
      url "https://github.com/outagedeck/cli/releases/download/v0.1.3/outagedeck_0.1.3_linux_amd64.tar.gz"
      sha256 "877613446b5371ee6a64f367420e761c0118957d9ec716cc71512b3efa809b85"
    end
  end

  def install
    bin.install "outagedeck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outagedeck version")
    output = shell_output("#{bin}/outagedeck alerts github cloudflare")
    assert_match "stack=github%2Ccloudflare", output
    assert_match "utm_content=alerts_command", output
  end
end
