class PrivateAiProxy < Formula
  desc "Local proxy and CLI for Attested Confidential Inference"
  homepage "https://github.com/Dstack-TEE/private-ai-gateway"
  url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.17.0/private-ai-proxy-cli-0.17.0-macos-arm64.tar.gz"
  version "0.17.0"
  sha256 "c91d7597b893af39e3247cc052a41d49379533f8fe88cb40b608a9060823bfaa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.17.0/private-ai-proxy-cli-0.17.0-linux-arm64.tar.gz"
      sha256 "dbe48f19cbad8b64e4bc87e4758f44d94c60c8610fe135534b98d0d6ecd32ac6"
    else
      url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v0.17.0/private-ai-proxy-cli-0.17.0-linux-x64.tar.gz"
      sha256 "c76340994d185bcdcdc2fae4e7f63634eb66d25fe60bd64bee28bee97ae82eb0"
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
