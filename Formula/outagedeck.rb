# frozen_string_literal: true

# Installs the prebuilt OutageDeck CLI release for the current platform.
class Outagedeck < Formula
  desc "Check live cloud and SaaS status from your terminal or CI"
  homepage "https://outagedeck.com"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/outagedeck/cli/releases/download/v0.1.2/outagedeck_0.1.2_darwin_arm64.tar.gz"
      sha256 "63616ed04428a02fd8dd71f4608c551723714a252a9bfb54cad0597bfd8ddca5"
    else
      url "https://github.com/outagedeck/cli/releases/download/v0.1.2/outagedeck_0.1.2_darwin_amd64.tar.gz"
      sha256 "43ef473270ef35bbf1ec022d995bf9214c483a72056682ab20df38ea78601fbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/outagedeck/cli/releases/download/v0.1.2/outagedeck_0.1.2_linux_arm64.tar.gz"
      sha256 "548e3e29c18da70a345d3a5bcc6055fba8e02e434fdc51ebaec6d4e757c655a0"
    else
      url "https://github.com/outagedeck/cli/releases/download/v0.1.2/outagedeck_0.1.2_linux_amd64.tar.gz"
      sha256 "f3663a2e20a759fccf539a27de1c40b99ca4cf1745ded8fda916486c8b3097d3"
    end
  end

  def install
    bin.install "outagedeck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outagedeck version")
  end
end
