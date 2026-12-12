# Homebrew cask for Router for Claude.
cask "router-for-claude" do
  version "1.3.0"
  sha256 "40d185f30a568ba49b0372b6f3d264686740823a08d8393ccbfea8331a43c29a"

  url "https://github.com/antwllm/router-for-claude/releases/download/v#{version}/Router-for-Claude-#{version}.dmg"
  name "Router for Claude"
  desc "Run several Claude Desktop instances, one per account"
  homepage "https://github.com/antwllm/router-for-claude"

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
