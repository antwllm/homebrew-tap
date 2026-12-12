# Homebrew cask for Router for Claude.
cask "router-for-claude" do
  version "1.2.0"
  sha256 "4748e90c029dd6f98d2d22bca32ca0c3104116cb714d9dc8ba989518905b06c5"

  url "https://github.com/antwllm/claude-router/releases/download/v#{version}/Router-for-Claude-#{version}.dmg"
  name "Router for Claude"
  desc "Run several Claude Desktop instances, one per account"
  homepage "https://github.com/antwllm/claude-router"

  # The app updates itself from its menu (Check for Updates…): `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  depends_on macos: :ventura

  app "Router for Claude.app"
  binary "#{appdir}/Router for Claude.app/Contents/MacOS/RouterForClaude", target: "router-for-claude"

  uninstall quit:   "io.github.antwllm.routerforclaude",
            script: {
              executable: "#{appdir}/Router for Claude.app/Contents/MacOS/RouterForClaude",
              args:       ["release"],
            }

  zap trash: [
    "~/Library/Application Support/Router for Claude/settings.json",
    "~/Library/Logs/RouterForClaude.log",
  ]
end
