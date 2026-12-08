class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.14.0/private-ai-proxy-cli-0.14.0-macos-arm64.tar.gz"
      sha256 "1cc3ca31edc69086e3d02c11ac6d3b3359663a6a9e64a12d6f02ede67d783db6"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.14.0/private-ai-proxy-cli-0.14.0-macos-x64.tar.gz"
      sha256 "b72033704096f5f5747a45e7cf4378a8ad4c3c422054f29536bbf152a06aa2dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.14.0/private-ai-proxy-cli-0.14.0-linux-arm64.tar.gz"
      sha256 "56a21102068ea905b962228f2217d1608c9144d4cb8da47e95726e0a0f7ec74a"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.14.0/private-ai-proxy-cli-0.14.0-linux-x64.tar.gz"
      sha256 "0115248480e02f414fd9684b7fdabe75d3e80d5280bdf2afa11ff12a6c18257d"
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
