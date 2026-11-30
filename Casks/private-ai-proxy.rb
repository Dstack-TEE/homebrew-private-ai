cask "private-ai-proxy" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "b3e311ea008e8e513490e67c2f3be46a1a2f5339c550a7d52aa62281cae4c66f",
         intel: "a5df4f3b4fa363614279ad7489878835795df77b49da764ea43e2309a36d855b"

  url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v#{version}/private-ai-proxy-#{version}-macos-#{arch}.dmg"
  name "Private AI Proxy"
  desc "Local verified proxy for private AI applications"
  homepage "https://redpill.ai/private-ai-proxy"

  livecheck do
    skip "Stable versions are published by the upstream release feed"
  end

  auto_updates true
  depends_on macos: :ventura

  app "Private AI Proxy.app"

  uninstall launchctl: "org.dstack.private-ai-proxy.backend",
            quit:      "org.dstack.private-ai-proxy"

  zap early_script: {
        executable: "/bin/sh",
        args:       [
          "-c",
          <<~SH,
            app="#{appdir}/Private AI Proxy.app/Contents/MacOS/private-ai-proxy"
            "$app" --yes service disable || true
            "$app" --yes service stop
            "$app" --yes stop --offline
          SH
        ],
      },
      trash:        [
        "~/.config/private-ai-proxy",
        "~/Library/Application Support/org.dstack.private-ai-proxy",
        "~/Library/LaunchAgents/org.dstack.private-ai-proxy.backend.plist",
      ]

  caveats <<~EOS
    A regular uninstall removes the app and its login agent but preserves
    agent configuration. Use `brew uninstall --zap --cask private-ai-proxy`
    to restore agent configuration and remove Private AI Proxy data.
  EOS
end
