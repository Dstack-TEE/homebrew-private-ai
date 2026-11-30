class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.0/private-ai-proxy-cli-0.12.0-macos-arm64.tar.gz"
      sha256 "03f1bc488f07e61cc7cd48a335543f080fff75918b630a2e242378d8171a7408"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.0/private-ai-proxy-cli-0.12.0-macos-x64.tar.gz"
      sha256 "a847a4ed9840ba42adec3c5336d36640cb83b15061b940d4a4f493539f9533ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.0/private-ai-proxy-cli-0.12.0-linux-arm64.tar.gz"
      sha256 "a0ea9a10cc92785047e2bcecb5346636c24b1346536b4a50bef7a8eb750f59d8"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.12.0/private-ai-proxy-cli-0.12.0-linux-x64.tar.gz"
      sha256 "aa030800829439ef5893d5bb2e59050eb8ed7e84c5f70e0336f6f1709340cbe5"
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
