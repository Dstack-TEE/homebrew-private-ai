class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.1/private-ai-proxy-cli-0.12.1-macos-arm64.tar.gz"
      sha256 "9a0966dc44b90c54ccae018e08523f0bf82e14d5b3b8c2f4b469ac2608cf0f60"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.1/private-ai-proxy-cli-0.12.1-macos-x64.tar.gz"
      sha256 "fbd816a3ac2f446a8e2b0f5ae7efec6eb5712d38872eb9b1506355b9419cd170"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.1/private-ai-proxy-cli-0.12.1-linux-arm64.tar.gz"
      sha256 "5d8e70fd35bc8428efaf7679c6c26e3beac118bdceeed5bb24d0ffce0b0da210"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.1/private-ai-proxy-cli-0.12.1-linux-x64.tar.gz"
      sha256 "0b791f092cc919ce472532b0022d98a47ce468ab50174de7142e43a1a19bfe6f"
    end
  end

  def install
    libexec.install "private-ai-proxy", "private-ai-proxy-service", "private-ai-proxy-helper"
    bin.install_symlink libexec/"private-ai-proxy" => "pap"
    bin.install_symlink libexec/"private-ai-proxy" => "private-ai-proxy"
    bin.install_symlink libexec/"private-ai-proxy" => "aci"
  end

  def caveats
    <<~EOS
      Enable the supervised login service with:
        pap service enable

      Before uninstalling while login supervision is enabled, run:
        pap --yes service disable
        pap --yes service stop
        pap --yes stop --offline
    EOS
  end

  test do
    assert_equal "private-ai-proxy #{version}", shell_output("#{bin}/pap --version").strip
    assert_predicate libexec/"private-ai-proxy-service", :executable?
    assert_predicate libexec/"private-ai-proxy-helper", :executable?
  end
end
