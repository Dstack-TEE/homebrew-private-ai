cask "private-ai-proxy" do
  version "0.17.0"
  sha256 "5f765013a48740505ee4ac6e04536e950aedc72dc281783c1598952fb9a487d5"

  url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v#{version}/private-ai-proxy-#{version}-macos-arm64.dmg"
  name "Private AI Proxy"
  desc "Local verified proxy for private AI applications"
  homepage "https://redpill.ai/private-ai-proxy"

  livecheck do
    skip "Stable versions are published by the upstream release feed"
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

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
