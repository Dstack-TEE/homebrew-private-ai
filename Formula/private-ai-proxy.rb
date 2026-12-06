class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.13.0/private-ai-proxy-cli-0.13.0-macos-arm64.tar.gz"
      sha256 "3e920676d2294ce16d8ffad46986c9e8b3048dbaa37692ae4abcb9dd365ae54a"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.13.0/private-ai-proxy-cli-0.13.0-macos-x64.tar.gz"
      sha256 "45956ed7a4d29acfa71a8599337d8e6eba0a72f812e0c88c2bb4424bdf8b1a20"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.13.0/private-ai-proxy-cli-0.13.0-linux-arm64.tar.gz"
      sha256 "aabc311e0f81cbff4d657d79b54275e127b6347648acea511466c38a889df537"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.13.0/private-ai-proxy-cli-0.13.0-linux-x64.tar.gz"
      sha256 "664d4a290533cbc383e168b1e7bdc20fe3cf71cfdcc17438acab04546d7b4883"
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
