class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.12.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.2/private-ai-proxy-cli-0.12.2-macos-arm64.tar.gz"
      sha256 "b5eee64d856e6b6fe61a697db20c04f3425cd575a51784abecc31f11200c17fc"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.2/private-ai-proxy-cli-0.12.2-macos-x64.tar.gz"
      sha256 "1b5bb63b0fc49311f2db532155f526d7fbe06a405fdd786f51cc28675cf4be08"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.2/private-ai-proxy-cli-0.12.2-linux-arm64.tar.gz"
      sha256 "4469315d4e915b6945a5818aaf50a67ed61f1ead6c4e01d4f599bc4e86d9d86e"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.2/private-ai-proxy-cli-0.12.2-linux-x64.tar.gz"
      sha256 "7aabc9ccd7c7d2153cd2651c2a1d25c6a16e22225019f3de2ee87570a4d456fd"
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
