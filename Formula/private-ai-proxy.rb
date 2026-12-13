class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.15.0/private-ai-proxy-cli-0.15.0-macos-arm64.tar.gz"
      sha256 "0607b20504c37611d14f8b88972b6f6af336418d5371b628643a87a95c92d508"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.15.0/private-ai-proxy-cli-0.15.0-macos-x64.tar.gz"
      sha256 "5e7a0f5355ead198fecf58a5626f8c7a453415c9e2dde30bbb9fc393d067332d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.15.0/private-ai-proxy-cli-0.15.0-linux-arm64.tar.gz"
      sha256 "5d1869ff78c90fbaf401eb9721c0ec0528d299ae7467c3312f5b17cbb14582e3"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.15.0/private-ai-proxy-cli-0.15.0-linux-x64.tar.gz"
      sha256 "3829dff2edcd6b96c418068e95767ea11eaf75fc551054fe0f2fab611d8a6217"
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
