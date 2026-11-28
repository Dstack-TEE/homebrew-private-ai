cask "private-ai-proxy" do
  arch arm: "arm64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "84abcbb911ae600f4d22bf5da76627f51607693639821dc34ef6fcda73c6baad",
         intel: "fe976353c50c8c8b9f1b6c295f4ca7695bfeecc2fd62d5657b8946306faf19d0"

  url "https://github.com/Dstack-TEE/private-ai-gateway/releases/download/desktop-v#{version}/private-ai-proxy-#{version}-macos-#{arch}.dmg"
  name "Private AI Proxy"
  desc "Local verified proxy for private AI applications"
  homepage "https://redpill.ai/private-ai-gateway"

  livecheck do
    skip "Stable versions are published by the upstream release feed"
  end

  auto_updates true
  depends_on macos: :ventura

  app "Private AI Proxy.app"

  uninstall launchctl: "org.dstack.private-ai-proxy.backend",
            quit:      "org.dstack.private-ai-proxy",
            script:    {
              executable: "/bin/sh",
              args:       [
                "-c",
                <<~SH,
                  app="#{appdir}/Private AI Proxy.app/Contents/MacOS/private-ai-proxy"
                  if output=$("$app" --yes service disable --for-uninstall 2>&1); then
                    printf '%s\n' "$output"
                  elif printf '%s\n' "$output" | grep -q "unexpected argument '--for-uninstall'"; then
                    "$app" --yes service disable
                  else
                    printf '%s\n' "$output" >&2
                    exit 1
                  fi
                  "$app" --yes service stop
                  if output=$("$app" --yes stop --offline --for-uninstall 2>&1); then
                    printf '%s\n' "$output"
                  elif printf '%s\n' "$output" | grep -q "unexpected argument '--for-uninstall'"; then
                    "$app" --yes stop --offline
                  else
                    printf '%s\n' "$output" >&2
                    exit 1
                  fi
                SH
              ],
            }

  zap trash: [
    "~/.config/private-ai-proxy",
    "~/Library/Application Support/org.dstack.private-ai-proxy",
    "~/Library/LaunchAgents/org.dstack.private-ai-proxy.backend.plist",
  ]
end
