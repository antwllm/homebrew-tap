# Homebrew cask for Router for Claude.
cask "router-for-claude" do
  version "1.3.1"
  sha256 "17284268d42072201bc0294560bad462f386544ef58609676e942f40defae4b9"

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
