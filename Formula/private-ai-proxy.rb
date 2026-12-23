class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.16.0/private-ai-proxy-cli-0.16.0-macos-arm64.tar.gz"
      sha256 "7ce943bf5f34956b72526eb811124efd877b2a55dce8c9070d041feaa448c532"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.16.0/private-ai-proxy-cli-0.16.0-macos-x64.tar.gz"
      sha256 "18e2e98c2b06b56321df37bf66de2cef5b964cc7d9fb3105864a05bd77799250"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.16.0/private-ai-proxy-cli-0.16.0-linux-arm64.tar.gz"
      sha256 "1d17b87eebaff11180c470f93f792a383b780815a4d9960dc4d1d2017767b010"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.16.0/private-ai-proxy-cli-0.16.0-linux-x64.tar.gz"
      sha256 "8031775e7b9a690ebfc1ac7fe5fe3313a626b28a5acdc1b81d4c0aaffbd0b918"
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
